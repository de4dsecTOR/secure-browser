#!/bin/bash
set -Eeuo pipefail

echo "[+] Running as:"
id
whoami

echo "[+] Creating temporary Firefox profile..."

PROFILE=$(mktemp -d)

echo "[+] Profile: $PROFILE"

cleanup() {
    echo "[+] Removing temporary profile..."
    rm -rf "$PROFILE"
}

trap cleanup EXIT INT TERM

# Launch Firefox (do NOT use exec)
firefox-esr \
    --new-instance \
    --no-remote \
    --profile "$PROFILE"

EXIT_CODE=$?

echo "[+] Firefox exited with code $EXIT_CODE"

exit "$EXIT_CODE"
