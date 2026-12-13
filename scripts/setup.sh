#!/usr/bin/env bash
# Jednorazowe przygotowanie komputera po sklonowaniu repo.
set -euo pipefail
cd "$(dirname "$0")/.."

need() { command -v "$1" >/dev/null 2>&1 || { echo "❌ Brak: $1 – $2"; MISSING=1; }; }
MISSING=0
need git    "https://git-scm.com"
need node   "brew install node"
need claude "npm i -g @anthropic-ai/claude-code"
need gh     "brew install gh && gh auth login"

if ! command -v agent-browser >/dev/null 2>&1 && command -v npm >/dev/null 2>&1; then
  echo "→ Instaluję agent-browser (CLI dla skilla agent-browser)"
  npm i -g agent-browser && agent-browser install
fi

if [ ! -f .env ]; then
  cp .env.example .env
  echo "→ Utworzono .env – uzupełnij ZOWIE_MCP_URL i ZOWIE_TOKEN."
fi

[ "$MISSING" = 0 ] && echo "✅ Gotowe." || echo "⚠️  Doinstaluj brakujące narzędzia i uruchom skrypt ponownie."
echo "Start: set -a; source .env; set +a; claude"
