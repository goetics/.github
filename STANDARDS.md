# goetics Engineering Standards

`goetics` is a public R&D lab for fast-moving, experimental agentic and systems tooling. These standards protect code quality and operational hygiene without adding bureaucracy.

## Repo Anatomy

Every repository in `goetics` includes:

- **`README.md`** — States what the tool does, its current lifecycle state, and how to run it.
- **`LICENSE`** — Explicit open-source license at repo root.
- **`AGENTS.md`** — Short executable contract for coding agents (`agy`, Codex, `legion`). Start from [templates/AGENTS.md](templates/AGENTS.md). Include a `SKILL.md` pointer if the repo ships agent skills.
- **Single-command `make check`** — One deterministic offline command that runs the repo's lint, format, typecheck, and test gates.

## Hygiene Invariants

- **Zero leaks:** Never commit secrets, API keys, tokens, personal paths, real hostnames, or private IPs. Use `example.com` and synthetic placeholders in tests and docs. A leaked secret is rotated immediately; deleting it from git does not undo exposure.
- **No local state:** Never commit databases, caches, run artifacts, or scratch outputs. Ignore them explicitly in `.gitignore`.
- **Verify before push:** `make check` must exit `0` offline before pushing to `main` or opening a PR. Never weaken, skip, or delete tests or linters to get a green check.
- **Zero-bloat dependencies:** Prefer the standard library and existing tools first. Commit exact lockfiles (`uv.lock`, `Cargo.lock`, etc.) so builds stay reproducible.
- **Rough, not rotten:** Unfinished docs and sharp edges are fine in experiments; swallowed errors, silent fallbacks, dead code pretending to work, and vacuous tests are not. Impossible states raise.
- **Boundary tests:** Test observable behavior, failure modes, and security boundaries. Skip coverage theater, mock towers, and prose-pinning assertions.

## Lifecycle States

Declare one lifecycle state near the top of `README.md` so visitors know what to expect:

- **`experimental`** — Early prototype or weekend hack. APIs and layouts break without notice.
- **`active`** — Used regularly and evolving. Breaking changes are noted in git history.
- **`stable`** — Battle-tested daily driver with deliberate, documented changes.
- **`archived`** — Read-only; no longer maintained.

Mature repos may graduate to `lowmagic`; stalled experiments move to `archived`.

## Visual Identity

[BRAND.md](BRAND.md) is the single source of truth for `goetics` visual identity (Ars Goetia wood-engraving marks, favicons, and social cards). Asset generation is handled externally by the `goetics/ars` asset skill (`skills/assets/SKILL.md`) consuming `BRAND.md`.
