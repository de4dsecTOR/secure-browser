#!/bin/bash
set -Eeuo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "$PROJECT_NAME"
echo "Version $VERSION"
echo
