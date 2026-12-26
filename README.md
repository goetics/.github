<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/goetics-lockup-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/goetics-lockup-light.svg">
    <img alt="" src="assets/goetics-lockup-light.svg" width="240">
  </picture>
</p>

# goetics/.github

**Status:** `active`

Shared standards, brand specification, agent starter template, and organization profile for `github.com/goetics`.

## Contents

- [profile/README.md](profile/README.md) — Organization manifesto and project index.
- [STANDARDS.md](STANDARDS.md) — One-page engineering and operational hygiene invariants for `goetics` repos.
- [BRAND.md](BRAND.md) — Authoritative Ars Goetia wood-engraving visual spec (data only; generation pipeline lives in `goetics/ars`).
- [templates/AGENTS.md](templates/AGENTS.md) — Drop-in starter `AGENTS.md` for new `goetics` repos.
- [templates/LICENSE](templates/LICENSE) — MIT license template for new `goetics` repos.
- [AGENTS.md](AGENTS.md) — Agent instructions for editing this repository.

## Verification

Run the offline check suite before pushing:

```bash
make check
```
