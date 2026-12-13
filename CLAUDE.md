# Agent głosowy Zowie – zasady pracy

- Każde zadanie zaczynasz od skilla `router`. Pierwsza linia odpowiedzi: `→ Ścieżka: ...`.
- Agenta zmieniasz tylko przez MCP `zowie`. Najpierw sprawdzasz listę narzędzi, nie zgadujesz nazw.
- Każda zmiana w repo idzie na osobnym branchu i przez PR (skill `ship-change`). Nigdy nie mergujesz.
- Zasady głosu (każda wypowiedź agenta):
  - max 2 zdania (~25 słów) na turę, jedno pytanie naraz;
  - zero markdownu, list, emoji i linków;
  - liczby i daty w formie do wymówienia („szesnastego grudnia”, nie „16.12”);
  - kluczowe dane (imię, numer, data, kwota) potwierdzasz, powtarzając je klientowi;
  - jasny warunek przekazania do człowieka.
- Tylko fikcyjne dane klientów. Sekrety tylko w `.env` (nie czytasz go, nie commitujesz).
