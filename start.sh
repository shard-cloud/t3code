#!/bin/sh
set -e

# Everything T3 Code and the agents keep lives under $HOME. On the Node runtime that
# is /app, the persistent volume: threads and pairings in ~/.t3, the Claude login in
# ~/.claude, the Codex login in ~/.codex and the tools the agents install in ~/.local.
export HOME=/app
export T3CODE_HOME=/app/.t3
export NPM_CONFIG_PREFIX=/app/.local
export PATH="/app/.local/bin:/app/node_modules/.bin:$PATH"

# The app runs as root in a container of its own. Claude Code refuses to run as root
# without asking for permissions (T3 Code's "Full access") unless it is told that it
# is in a sandbox, and Chrome's own sandbox can't start as root.
export IS_SANDBOX=1
export T3CODE_SERVER_BROWSER_SANDBOX=0

# Where new projects go, away from the template's own files.
mkdir -p /app/projects
cd /app/projects

# Every browser and phone has to be paired. When the server is up, print a link that
# works once, on the public address: the one the server prints has the container's.
(
  until curl -fs -o /dev/null http://127.0.0.1:80/; do sleep 1; done
  sleep 1 # after the server's own link
  echo "=== Open the Pair URL below to connect your browser (works once, for 30 minutes) ==="
  t3 auth pairing create --ttl 30m --base-url "$PUBLIC_ORIGIN"
) &

# Only 0.0.0.0:80 is routed to the app.
exec t3 serve --host 0.0.0.0 --port 80
