# AGENTS.md

Drop-in agent contract for `goetics` repositories. Copy to your repo root and fill in bracketed placeholders.

- **Verify:** Run `make check` offline before committing or pushing changes. Do not weaken, skip, or delete tests or linters to pass.
- **Public repo:** No secrets, PII, or personal paths.
- **Standards:** Follow [goetics/.github/STANDARDS.md](https://github.com/goetics/.github/blob/main/STANDARDS.md).
- **Visual Identity:** Follow [goetics/.github/BRAND.md](https://github.com/goetics/.github/blob/main/BRAND.md) for marks, favicons, and social cards.
- **Skills:** `[If this repo ships agent skills, read SKILL.md first; otherwise delete this line.]`
- **Boundaries:**
  - Owned source: `[e.g., src/, tests/]`
  - Never commit local data, caches, or run artifacts (`data/`, `artifacts/`, `.env`).
  - Keep dependencies minimal; prefer stdlib and commit lockfiles.
- **Commits:** Small, imperative commits (`feat:`, `fix:`, `docs:`, `refactor:`). Never run `git push`, tag, or publish without explicit user authorization.
