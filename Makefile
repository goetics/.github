.PHONY: check

define CHECK_SCRIPT
import ipaddress, pathlib, re, sys

root = pathlib.Path(".")
errors = []

secret_res = [
    ("api_key", re.compile(r"\b(?:sk-(?:or-v1|proj|live|svcacct|ant)-[A-Za-z0-9_-]{16,}|AIza[0-9A-Za-z_-]{35}|AKIA[0-9A-Z]{16}|gh[opsur]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,})\b")),
    ("private_key", re.compile(r"-----BEGIN [A-Z0-9 ]*PRIVATE KEY-----")),
    ("home_path", re.compile(r"(?<![A-Za-z0-9_])/(?:home|Users)/[A-Za-z0-9._-]+(?:/|\b)")),
    ("internal_hostname", re.compile(r"\b[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.(?:corp|internal|intranet|lan|local|localdomain|home\.arpa|ts\.net)\b")),
]
ipv4_re = re.compile(r"\b(\d{1,3}(?:\.\d{1,3}){3})\b")
email_re = re.compile(r"(?<![A-Za-z0-9._%+-])[A-Za-z0-9._%+-]+@([A-Za-z0-9.-]+\.[A-Za-z]{2,})\b")
fenced_re = re.compile(r"```[\s\S]*?```", re.MULTILINE)
inline_code_re = re.compile(r"`[^`]*`")
link_re = re.compile(r"\[[^\]]+\]\(([^)#\n]+?)(?:#[^)\n]+)?\)")
html_asset_re = re.compile(r"""(?:src|srcset)=["']([^"']+)["']""")

for p in sorted(root.rglob("*")):
    if not p.is_file() or any(part == ".git" for part in p.parts):
        continue
    if p.suffix.lower() in {".png", ".ico", ".jpg", ".jpeg", ".pdf"}:
        continue
    text = p.read_text(encoding="utf-8")
    rel = p.as_posix()
    for i, line in enumerate(text.splitlines(), 1):
        for name, pat in secret_res:
            if pat.search(line):
                errors.append(f"{rel}:{i}: matched {name}")
        for m in ipv4_re.finditer(line):
            try:
                ip = ipaddress.IPv4Address(m.group(1))
            except ValueError:
                continue
            if ip.is_private or ip.is_link_local:
                errors.append(f"{rel}:{i}: matched private_ip")
        for m in email_re.finditer(line):
            if m.group(1).lower() not in {"example.com", "example.org"}:
                errors.append(f"{rel}:{i}: matched non_example_email")
    if p.suffix == ".md":
        stripped = inline_code_re.sub("", fenced_re.sub("", text))
        for m in link_re.finditer(stripped):
            t = m.group(1).strip()
            if t.startswith(("http://", "https://", "mailto:")):
                continue
            if not (p.parent / t).resolve().exists():
                errors.append(f"{rel}: broken relative link {t}")
        for m in html_asset_re.finditer(stripped):
            t = m.group(1).strip().split()[0]
            if t.startswith(("http://", "https://", "data:")):
                continue
            if not (p.parent / t).resolve().exists():
                errors.append(f"{rel}: missing local asset {t}")

std = root / "STANDARDS.md"
words = len(std.read_text(encoding="utf-8").split())
if words > 600:
    errors.append(f"STANDARDS.md word count {words} exceeds 600-word ceiling")

brand = (root / "BRAND.md").read_text(encoding="utf-8")
parts = brand.split("\n---\n", 1)
if not (brand.startswith("---\n") and len(parts) == 2):
    errors.append("BRAND.md missing valid YAML frontmatter delimiters")
else:
    fm_lines = parts[0].splitlines()[1:]
    parsed = {}
    cur_map = None
    for idx, raw in enumerate(fm_lines, 2):
        if not raw.strip() or raw.strip().startswith("#"):
            continue
        if raw.startswith("  ") and cur_map is not None:
            if ":" not in raw:
                errors.append(f"BRAND.md:{idx}: malformed nested frontmatter line")
                continue
            k, v = raw.strip().split(":", 1)
            parsed[cur_map][k.strip()] = v.strip()
        elif ":" in raw:
            k, v = raw.split(":", 1)
            k, v = k.strip(), v.strip()
            if v == "":
                parsed[k] = {}
                cur_map = k
            else:
                parsed[k] = v
                cur_map = None
        else:
            errors.append(f"BRAND.md:{idx}: malformed frontmatter line")

    req_scalars = (
        "schema_version", "org", "style_id", "construction_mode", "color_mode",
        "master_viewbox", "requires_light_dark_variants", "contact_sheet_check_sizes_px",
        "favicon_viewbox", "favicon_ico_sizes_px", "og_card_size_px", "og_card_surface",
        "readme_mark_width_px",
    )
    for k in req_scalars:
        val = parsed.get(k)
        if not isinstance(val, str) or not val or val in {"[]", '""', "''"}:
            errors.append(f"BRAND.md frontmatter missing or empty {k}")
    if parsed.get("construction_mode") not in {"raster_to_vector", "pure_svg"}:
        errors.append("BRAND.md construction_mode must be raster_to_vector or pure_svg")
    if parsed.get("color_mode") not in {"monochrome", "ink_plus_accent"}:
        errors.append("BRAND.md color_mode must be monochrome or ink_plus_accent")
    for nested in ("surfaces", "ink"):
        sub = parsed.get(nested)
        if not isinstance(sub, dict) or not sub.get("light") or not sub.get("dark"):
            errors.append(f"BRAND.md frontmatter {nested} requires non-empty light and dark entries")

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print(f"OK: STANDARDS.md={words}/600 words, BRAND.md frontmatter parsed, links and leak checks passed.")
endef
export CHECK_SCRIPT

check:
	@python3 -c "$$CHECK_SCRIPT"
