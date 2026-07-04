#!/bin/bash
set -Eeuo pipefail

PROFILE=$(mktemp -d)

cleanup() {
    rm -rf "$PROFILE"
}

trap cleanup EXIT INT TERM

exec firefox-esr \
    --new-instance \
    --no-remote \
    --profile "$PROFILE"
