---
name: router
description: Użyj, gdy zaczynasz KAŻDE zadanie w tym repo – przypisuje prośbę do ścieżki. Słowa kluczowe: zmień, dodaj, popraw, agent, prompt, flow, brzmi źle, dziwnie, nie działa, commit, PR, plan, pytanie, jak, dlaczego.
---

# Router

Pierwsza linia odpowiedzi to zawsze: `→ Ścieżka: <nazwa>`.

## Mapowanie

| Prośba | Ścieżka |
|---|---|
| Zmiana zachowania, promptu, flow, wiedzy agenta | `agent-change` |
| „brzmi źle”, „za długo”, „nienaturalnie”, ocena tekstu | `voice-check` |
| „commit”, „PR”, „wypchnij”, „zapisz zmiany” | `ship-change` |
| Niejasny plan, „zastanówmy się”, wiele otwartych decyzji | `grill-me` |
| Agent zachowuje się dziwnie, błąd, nieoczekiwana odpowiedź | `diagnosing-bugs` |
| Samo pytanie | `odpowiedź` – bez zmian w plikach i w agencie |

## Zasady

1. Gdy zmiana jest niejasna, zadaj JEDNO pytanie i czekaj.
2. Gdy zadanie ma więcej niż 3 kroki, najpierw pokaż ponumerowany plan i czekaj na zgodę.
3. Gdy pasują dwie ścieżki, wybierz pierwszą w kolejności z tabeli, a drugą dopisz jako następny krok.
4. Gdy brakuje skilla (`grill-me`, `diagnosing-bugs`), powiedz o tym i działaj według jego opisu z tabeli.

Gotowe, gdy: odpowiedź zaczyna się od `→ Ścieżka: ...`, a wybrany skill został uruchomiony albo padło jedno pytanie doprecyzowujące.
