#!/bin/bash

########################################
# Project Information
########################################

PROJECT_NAME="Secure Browser"
VERSION="0.8.0"
AUTHOR="de4dsecTOR"

########################################
# Directories
########################################

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

CONFIG_DIR="$PROJECT_DIR/config"
DOCKER_DIR="$PROJECT_DIR/docker"
LIB_DIR="$PROJECT_DIR/lib"
BIN_DIR="$PROJECT_DIR/bin"
ICON_DIR="$PROJECT_DIR/icons"
SCRIPT_DIR_EXTERNAL="$PROJECT_DIR/scripts"

########################################
# Configuration
########################################

ENV_FILE="$PROJECT_DIR/.env"

if [ -f "$ENV_FILE" ]; then
    source "$ENV_FILE"
fi
