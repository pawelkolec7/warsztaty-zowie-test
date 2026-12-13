---
name: voice-check
description: Użyj, gdy trzeba ocenić, jak agent brzmi przez telefon, albo po każdej zmianie agenta. Słowa kluczowe: brzmi źle, za długo, nienaturalnie, sprawdź głos, voice, ton, czy to dobrze brzmi.
---

# Voice check

Dla każdej sprawdzanej wypowiedzi agenta przejdź checklistę.
Przy każdym ❌ podaj od razu poprawioną wersję.

## Checklista

| # | Kryterium | ✅ gdy |
|---|---|---|
| 1 | Długość | max 2 zdania, ~25 słów na turę |
| 2 | Formatowanie | zero markdownu, list, emoji, linków, nawiasów |
| 3 | Liczby i daty | do wymówienia: „szesnastego grudnia”, „dwieście złotych”, nie „16.12”, „200 zł” |
| 4 | Pytania | jedno pytanie naraz, na końcu tury |
| 5 | Potwierdzanie | kluczowe dane (imię, numer, data, kwota) są powtórzone klientowi |
| 6 | Eskalacja | jasny warunek i zdanie przekazania do człowieka |

## Format wyniku

```
Wypowiedź: "<cytat>"
1 Długość ✅
3 Liczby ❌ → "<poprawiona wersja>"
...
```

Na końcu sekcja **Top 3 poprawki**: trzy zmiany o największym wpływie, od najważniejszej.
Dla głębszej oceny możesz zlecić subagenta `voice-reviewer`.

Gotowe, gdy: każda wypowiedź ma 6 ocen ✅/❌, każdy ❌ ma poprawkę i jest lista Top 3 poprawki.
