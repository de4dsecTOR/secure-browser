#!/bin/bash
set -Eeuo pipefail

########################################
# Load Libraries
########################################

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
source "$LIB_DIR/ui.sh"

########################################
# Load Checks
########################################

source "$LIB_DIR/checks/docker.sh"
source "$LIB_DIR/checks/image.sh"
source "$LIB_DIR/checks/downloads.sh"
source "$LIB_DIR/checks/profile.sh"
source "$LIB_DIR/checks/display.sh"
source "$LIB_DIR/checks/internet.sh"

########################################
# Load Repairs
########################################

source "$LIB_DIR/repairs/image.sh"
source "$LIB_DIR/repairs/downloads.sh"
source "$LIB_DIR/repairs/profile.sh"

print_header

echo "Running automatic repairs..."
echo

########################################
# Docker Installed
########################################

if ! check_docker_installed; then
    print_fail "Docker is not installed."
    echo "Please install Docker manually."
    exit 1
fi

########################################
# Docker Daemon
########################################

if ! check_docker_daemon; then
    print_fail "Docker daemon is not running."
    echo "Start Docker and run repair again."
    exit 1
fi

########################################
# Docker Image
########################################

if check_docker_image; then
    print_pass "Docker image exists."
else
    print_warn "Docker image missing."
    repair_docker_image

    if check_docker_image; then
        print_pass "Docker image rebuilt."
    else
        print_fail "Failed to rebuild Docker image."
    fi
fi

########################################
# Downloads Folder
########################################

if check_downloads_folder; then
    print_pass "Downloads folder exists."
else
    print_warn "Creating Downloads folder..."
    repair_downloads_folder

    if check_downloads_folder; then
        print_pass "Downloads folder created."
    else
        print_fail "Failed to create Downloads folder."
    fi
fi

########################################
# Privacy Profile
########################################

if check_privacy_profile; then
    print_pass "Privacy profile found."
else
    print_warn "Restoring privacy profile..."
    repair_privacy_profile

    if check_privacy_profile; then
        print_pass "Privacy profile restored."
    else
        print_fail "Failed to restore privacy profile."
    fi
fi

########################################
# DISPLAY
########################################

if check_display; then
    print_pass "DISPLAY detected."
else
    print_warn "DISPLAY not detected."
    echo "Cannot repair automatically."
fi

########################################
# Internet
########################################

if check_internet; then
    print_pass "Internet connection available."
else
    print_warn "Internet unavailable."
fi

echo
echo "Repair complete."
echo
echo "Run:"
echo
echo "    secure-browser doctor"
echo
echo "to verify everything is working."
