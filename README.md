# Agent głosowy Zowie – konfiguracja Claude Code

Repo zawiera gotową konfigurację Claude Code: zasady (`CLAUDE.md`), połączenie z MCP Zowie,
uprawnienia, skille (własne i zewnętrzne), subagenta `voice-reviewer` oraz listę pluginów.

## Start (po sklonowaniu)

```bash
git clone <url-repo> && cd <folder-repo>
./scripts/setup.sh                # sprawdza narzędzia, instaluje agent-browser, tworzy .env
# uzupełnij .env (ZOWIE_MCP_URL, ZOWIE_TOKEN) – token dostajesz od właściciela, nie z repo
set -a; source .env; set +a
claude
```

Przy pierwszym uruchomieniu Claude Code:
1. zapyta o zaufanie do folderu → **Tak**,
2. zapyta o serwer MCP `zowie` z `.mcp.json` → **Zatwierdź**,
3. zaproponuje instalację pluginów z `.claude/settings.json` → **Zainstaluj**.

Sprawdzenie: `/mcp` (zowie połączony), `/plugin` (6 pluginów), `/skills`.

## Co jest w repo

| Ścieżka | Po co |
|---|---|
| `CLAUDE.md` | zasady pracy i zasady głosu |
| `.mcp.json` | serwer MCP `zowie` (wartości z `.env`) |
| `.claude/settings.json` | uprawnienia + pluginy z `claude-plugins-official` |
| `.claude/skills/` | router, agent-change, voice-check, ship-change + skille zewnętrzne |
| `.claude/agents/voice-reviewer.md` | ocena, jak agent brzmi przez telefon |
| `skills-lock.json` | wersje skilli zewnętrznych (`npx skills`) |

Sekrety tylko w `.env` (jest w `.gitignore`). Każdy ma własny token.
