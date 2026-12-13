---
name: ship-change
description: Użyj, gdy zmiany w repo trzeba zapisać i wysłać do przeglądu. Słowa kluczowe: commit, PR, pull request, wypchnij, push, zapisz zmiany, ship.
---

# Ship change

## Kroki

1. **Diff:** `git status` i `git diff` (także `--staged`).
2. **Bezpieczeństwo – STOP**, jeśli w diffie jest:
   - plik `.env` lub `.env.*` (poza `.env.example`),
   - token, klucz, hasło, `Bearer <wartość>`, prawdziwe dane klienta.
   Wtedy nic nie commitujesz, tylko pokazujesz problem.
3. **Branch:** jeśli jesteś na `main`, utwórz `feat/<krotki-opis>` lub `fix/<krotki-opis>` (kebab-case).
4. **Commit:** Conventional Commit, np. `feat: dodaj potwierdzanie numeru zamówienia`. Dodajesz tylko pliki związane ze zmianą.
5. **Push:** `git push -u origin <branch>` (bez `--force`).
6. **PR:** `gh pr create` z opisem: co, dlaczego, jak sprawdzić. Pokaż link (`gh pr view`).

## Zasady

- Nigdy nie mergujesz PR i nie pushujesz na `main`.
- Gdy brakuje `gh` lub remote, kończysz na lokalnym commicie i mówisz, czego brakuje.

Gotowe, gdy: zmiany są na osobnym branchu w commicie Conventional Commits, PR jest utworzony (link pokazany) i nie jest zmergowany.
