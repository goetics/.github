# AGENTS.md

Instructions for coding agents editing `goetics/.github`.

- **Verify:** Run `make check` offline before committing or pushing changes.
- **Public repo:** No secrets, PII, personal paths, or internal hostnames.
- **Scope guardrails:**
  - Keep [STANDARDS.md](STANDARDS.md) within its one-page ceiling (`<= 600` words). Add a rule only if it prevents a real failure mode.
  - Keep [BRAND.md](BRAND.md) strictly **Brand Spec (Data)**—never embed generation scripts or pipeline orchestration logic here (that belongs in `goetics/ars/skills/assets/SKILL.md`).
  - Preserve the YAML frontmatter schema in [BRAND.md](BRAND.md) so org-agnostic tooling can parse it without org-specific branching.
- **Git:** Small, imperative commits (`feat:`, `fix:`, `docs:`). Never push without explicit user authorization.
