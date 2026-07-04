#!/bin/bash
set -Eeuo pipefail

echo "[+] Creating temporary Firefox profile..."

PROFILE=$(mktemp -d)

cleanup() {
    echo "[+] Removing temporary profile..."
    rm -rf "$PROFILE"
}

trap cleanup EXIT INT TERM

echo "[+] Profile: $PROFILE"

exec firefox-esr \
    --new-instance \
    --no-remote \
    --profile "$PROFILE"
