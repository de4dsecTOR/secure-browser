#!/bin/bash
set -Eeuo pipefail

echo "[+] Running as:"
id
whoami

mkdir -p /tmp/firefox

PROFILE=$(mktemp -d /tmp/firefox/profile-XXXXXX)

echo "[+] Using privacy profile: $PRIVACY_PROFILE"

cp "/config/${PRIVACY_PROFILE}.js" \
   "$PROFILE/user.js"

echo "[+] Profile: $PROFILE"

cleanup() {
    echo "[+] Removing temporary profile..."
    rm -rf "$PROFILE"
}

trap cleanup EXIT INT TERM

firefox-esr \
    --new-instance \
    --no-remote \
    --profile "$PROFILE"

EXIT_CODE=$?

echo "[+] Firefox exited."

exit "$EXIT_CODE"
