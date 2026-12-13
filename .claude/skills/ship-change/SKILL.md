---
name: ship-change
description: Use when repo changes need to be committed and pushed. Keywords (PL/EN): commit, wypchnij, push, zapisz zmiany, save changes, ship.
---

# Ship change

## Steps

1. **Diff:** `git status` and `git diff` (also `--staged`).
2. **Security – STOP** if the diff contains:
   - a `.env` or `.env.*` file (except `.env.example`),
   - a token, key, password, `Bearer <value>`, or real customer data.
   In that case commit nothing and only show the problem.
3. **Commit:** a Conventional Commit on the current branch, e.g. `feat: dodaj potwierdzanie numeru zamówienia`. Add only the files related to the change.
4. **Push:** `git push` (never `--force`).

## Rules

- Work on the current branch (usually `main`). Create a branch or a PR only when the user asks for it.
- When the remote is missing, stop at a local commit and say so.

Done when: the changes are in a Conventional Commits commit and pushed.
