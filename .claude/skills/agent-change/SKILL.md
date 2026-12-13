---
name: agent-change
description: Użyj, gdy trzeba zmienić agenta Zowie – prompt, instrukcje, flow, intencje, wiedzę, eskalację, powitanie. Słowa kluczowe: zmień agenta, dodaj do agenta, popraw prompt, nowy flow, eskalacja, powitanie, Zowie.
---

# Zmiana agenta przez MCP zowie

## Kroki

1. **Narzędzia:** wypisz dostępne narzędzia `mcp__zowie__*`. Używaj tylko tych, które istnieją. Jeśli serwer nie odpowiada, zatrzymaj się i poproś o sprawdzenie `ZOWIE_MCP_URL` i `ZOWIE_TOKEN`.
2. **Obecny stan:** odczytaj aktualną konfigurację fragmentu, który ma się zmienić, i pokaż ją (cytat).
3. **Plan:** pokaż plan w formie „przed → po” i nazwij narzędzie MCP, którego użyjesz.
4. **Zgoda:** czekaj na wyraźne „tak”. Bez zgody nic nie zapisujesz.
5. **Zmiana:** wprowadź ją przez MCP `zowie`, w najmniejszym możliwym zakresie.
6. **Weryfikacja:** odczytaj stan ponownie i pokaż, co się faktycznie zmieniło (diff przed/po).
7. **Głos:** uruchom skill `voice-check` na nowych wypowiedziach agenta.

## Zasady

- Nie zgadujesz nazw narzędzi ani pól. Gdy czegoś brakuje w MCP, mówisz to wprost.
- W przykładach i testach używasz tylko fikcyjnych danych klientów.
- Jeśli zmiana dotyczy też plików w repo, kończysz przez `ship-change`.

Gotowe, gdy: zmiana jest zapisana w Zowie, pokazano diff przed/po i voice-check nie ma ❌ (albo poprawki są zaproponowane).
