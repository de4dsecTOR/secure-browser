#!/bin/bash
set -Eeuo pipefail

########################################
# Load Libraries
########################################

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
source "$LIB_DIR/ui.sh"
source "$LIB_DIR/installer.sh"

########################################
# Load Checks
########################################

source "$LIB_DIR/checks/docker.sh"
source "$LIB_DIR/checks/image.sh"
source "$LIB_DIR/checks/downloads.sh"

########################################
# Load Repairs
########################################

source "$LIB_DIR/repairs/image.sh"
source "$LIB_DIR/repairs/downloads.sh"

########################################
# Header
########################################

print_header

echo "Starting setup..."
echo

########################################
# Docker Installation
########################################

echo "[1/6] Checking Docker..."

if ! check_docker_installed; then
    print_fail "Docker is not installed."
    echo
    echo "Please install Docker first."
    exit 1
fi

print_pass "Docker installed."

########################################
# Docker Daemon
########################################

echo
echo "[2/6] Checking Docker daemon..."

if ! check_docker_daemon; then
    print_fail "Docker daemon is not running."
    echo
    echo "Start Docker and run setup again."
    exit 1
fi

print_pass "Docker daemon running."

########################################
# Downloads Folder
########################################

echo
echo "[3/6] Preparing Downloads folder..."

if ! check_downloads_folder; then
    repair_downloads_folder
fi

print_pass "Downloads folder ready."

########################################
# Docker Image
########################################

echo
echo "[4/6] Preparing Docker image..."

if ! check_docker_image; then
    repair_docker_image
fi

print_pass "Docker image ready."

########################################
# Install Launcher
########################################

echo
echo "[5/6] Installing launcher..."

install_launcher

########################################
# Final Diagnostics
########################################

echo
echo "[6/6] Running diagnostics..."

"$LIB_DIR/doctor.sh"

echo
print_pass "Setup completed successfully!"
echo
echo "You can now launch Secure Browser by running:"
echo
echo "    secure-browser"
echo
