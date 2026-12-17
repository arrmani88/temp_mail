#!/usr/bin/env bash
# Builds the web app and uploads it to the VPS, replacing the version there.
#
#   ./deploy/deploy.sh
#
# The VPS's proxy (a project of its own, in ~/proxy on the server) serves the
# folder at https://tempemail.elboudali.dev. A new upload shows at once, with
# no restart.
#
# It connects to the SSH host "vps", which you define once in ~/.ssh/config.
# To use another, set DEPLOY_TARGET:
#   DEPLOY_TARGET=me@203.0.113.7 ./deploy/deploy.sh
set -euo pipefail

TARGET="${DEPLOY_TARGET:-vps}"
REMOTE_DIR="/var/www/tempemail"
FLUTTER="${FLUTTER:-$(command -v flutter || echo "$HOME/development/flutter/bin/flutter")}"

cd "$(dirname "$0")/.."

"$FLUTTER" build web --release

# The trailing slash on build/web/ copies the folder's contents, not the folder.
# --delete removes files on the server that the new build no longer has.
rsync -az --delete --exclude .last_build_id build/web/ "$TARGET:$REMOTE_DIR/"

echo "Deployed to $TARGET:$REMOTE_DIR"
