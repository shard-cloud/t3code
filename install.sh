#!/bin/sh
set -e

# Runs before start.sh, in the start command. The panel shows the app as building
# while it does, which depends on this file's name: don't rename it.

# Checked here to stop before the download.
if [ -z "$PUBLIC_ORIGIN" ]; then
  echo "PUBLIC_ORIGIN is not set: it is this app's public URL, used in the pairing link." >&2
  exit 1
fi

# As in start.sh.
export HOME=/app
export T3CODE_HOME=/app/.t3
export NPM_CONFIG_PREFIX=/app/.local
export PATH="/app/.local/bin:/app/node_modules/.bin:$PATH"

# The first start downloads T3 Code itself (about 200 MB) into ~/.t3.
t3 --version
