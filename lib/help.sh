#!/bin/bash
set -Eeuo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

cat <<EOF

$PROJECT_NAME

Usage:

secure-browser [command]

Commands

launch        Launch Secure Browser
doctor        Run diagnostics
repair        Repair detected problems
setup         Perform initial setup
uninstall     Remove Secure Browser
version       Show version
help          Show this help

EOF
