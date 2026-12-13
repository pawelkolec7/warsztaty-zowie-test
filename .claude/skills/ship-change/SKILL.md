---
name: ship-change
description: Use when repo changes need to be saved and sent for review. Keywords (PL/EN): commit, PR, pull request, wypchnij, push, zapisz zmiany, save changes, ship.
---

# Ship change

## Steps

1. **Diff:** `git status` and `git diff` (also `--staged`).
2. **Security – STOP** if the diff contains:
   - a `.env` or `.env.*` file (except `.env.example`),
   - a token, key, password, `Bearer <value>`, or real customer data.
   In that case commit nothing and only show the problem.
3. **Branch:** if you are on `main`, create `feat/<short-description>` or `fix/<short-description>` (kebab-case).
4. **Commit:** a Conventional Commit, e.g. `feat: dodaj potwierdzanie numeru zamówienia`. Add only the files related to the change.
5. **Push:** `git push -u origin <branch>` (no `--force`).
6. **PR:** `gh pr create` with a description: what, why, how to verify. Show the link (`gh pr view`).

## Rules

- Never merge a PR and never push to `main`.
- When `gh` or the remote is missing, stop at a local commit and say what is missing.

Done when: the changes are on a separate branch in a Conventional Commits commit, the PR is created (link shown) and not merged.
