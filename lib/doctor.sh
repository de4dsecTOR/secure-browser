#!/bin/bash
set -Eeuo pipefail

########################################
# Load Libraries
########################################

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
source "$LIB_DIR/ui.sh"

########################################
# Load Check Modules
########################################

source "$LIB_DIR/checks/docker.sh"
source "$LIB_DIR/checks/image.sh"
source "$LIB_DIR/checks/downloads.sh"
source "$LIB_DIR/checks/profile.sh"
source "$LIB_DIR/checks/display.sh"
source "$LIB_DIR/checks/internet.sh"

########################################
# Counters
########################################

PASS_COUNT=0
FAIL_COUNT=0
WARN_COUNT=0

########################################
# Helper Functions
########################################

pass() {
    print_pass "$1"
    ((PASS_COUNT++))
}

fail() {
    print_fail "$1"
    ((FAIL_COUNT++))
}

warn() {
    print_warn "$1"
    ((WARN_COUNT++))
}

########################################
# Header
########################################

print_header
echo "Running system diagnostics..."
echo

########################################
# Docker
########################################

echo "[Docker]"

if check_docker_installed; then
    pass "Docker is installed"
else
    fail "Docker is not installed"
fi

if check_docker_daemon; then
    pass "Docker daemon is running"
else
    fail "Docker daemon is not running"
fi

if check_docker_image; then
    pass "Docker image exists"
else
    fail "Docker image '$IMAGE_NAME' is missing"
fi

echo

########################################
# Configuration
########################################

echo "[Configuration]"

if check_privacy_profile; then
    pass "Privacy profile: $PRIVACY_PROFILE"
else
    fail "Privacy profile '$PRIVACY_PROFILE' not found"
fi

if check_downloads_folder; then
    pass "Downloads folder exists"
else
    fail "Downloads folder does not exist"
fi

echo

########################################
# Environment
########################################

echo "[Environment]"

if check_display; then
    pass "DISPLAY detected ($DISPLAY)"
else
    fail "DISPLAY environment variable not found"
fi

if check_internet; then
    pass "Internet connection available"
else
    warn "Internet connection unavailable"
fi

echo

########################################
# Summary
########################################

echo "========================================"
echo "Doctor Summary"
echo "========================================"

printf "Passed   : %d\n" "$PASS_COUNT"
printf "Warnings : %d\n" "$WARN_COUNT"
printf "Failed   : %d\n" "$FAIL_COUNT"

echo

########################################
# Overall Status
########################################

if [ "$FAIL_COUNT" -eq 0 ]; then
    if [ "$WARN_COUNT" -eq 0 ]; then
        print_pass "Secure Browser is ready to use."
    else
        print_warn "Secure Browser is usable, but there are warnings."
    fi
else
    print_fail "Problems were detected."
    echo
    echo "Run:"
    echo "    secure-browser repair"
    echo
fi
