#!/bin/bash
set -Eeuo pipefail

source "$(dirname "$0")/common.sh"

IMAGE_NAME="secure-browser"

echo "[1/3] Checking Docker..."

docker info >/dev/null

echo "[2/3] Building image..."

docker build \
    -f "$PROJECT_DIR/docker/Dockerfile" \
    --build-arg UID=$(id -u) \
    --build-arg GID=$(id -g) \
    --build-arg USERNAME=$(whoami) \
    -t "$IMAGE_NAME" \
    "$PROJECT_DIR"

echo "[3/3] Launching Firefox..."

xhost +SI:localuser:$(whoami) >/dev/null 2>&1 || true

docker run --rm \
    --name "$CONTAINER_NAME" \
    -e DISPLAY="$DISPLAY" \
    -e PRIVACY_PROFILE="$PRIVACY_PROFILE" \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v "$DOWNLOADS":/home/$(whoami)/Downloads \
    --tmpfs /tmp:rw,nosuid,nodev,size=512m \
    "$IMAGE_NAME"
