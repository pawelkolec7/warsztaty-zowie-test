# Agent Zowie – konfiguracja Claude Code

Konfiguracja Claude Code do pracy nad agentem głosowym Zowie.

## Start

```bash
git clone <url-repo> && cd <folder-repo>
./scripts/setup.sh                # tworzy .env i instaluje potrzebne narzędzia
# wpisz do .env swój ZOWIE_MCP_URL i ZOWIE_TOKEN (token dostajesz od właściciela repo)
set -a; source .env; set +a
claude
```

Przy pierwszym uruchomieniu zatwierdź folder, serwer MCP `zowie` i instalację pluginów.

## Co jest w repo

```
.claude/
  settings.json     uprawnienia Claude i pluginy
  skills/           skille, czyli gotowe instrukcje dla Claude
scripts/setup.sh    przygotowanie komputera po sklonowaniu
.mcp.json           połączenie z Zowie (adres i token bierze z .env)
.env.example        wzór pliku .env
skills-lock.json    wersje skilli pobranych z zewnątrz
.gitignore          pliki, które nie trafiają do repo (m.in. .env)
.gitattributes      jednakowe końce linii na każdym systemie
```

## Skille

| Skill | Do czego |
|---|---|
| `agent-change` | zmiana agenta w Zowie: prompt, flow, wiedza |
| `voice-check` | sprawdzenie, jak agent brzmi przez telefon |
| `ship-change` | commit i push zmian |
| `router` | podpowiada, którego skilla użyć |
| `grilling` | przepytanie z planu, gdy decyzje są niejasne |
| `diagnosing-bugs` | szukanie przyczyny, gdy coś działa źle |
| `writing-for-agents` | jak pisać skille |
| `agent-browser` | sterowanie przeglądarką |
| `find-skills` | szukanie nowych skilli |

test
