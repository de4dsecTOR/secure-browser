#!/bin/bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

set -a
source "$SCRIPT_DIR/.env"
set +a

IMAGE_NAME="secure-browser"

echo "[1/3] Checking Docker..."

docker info >/dev/null

echo "[2/3] Building image..."

docker build \
	--build-arg UID=$(id -u) \
    --build-arg GID=$(id -g) \
    --build-arg USERNAME=$(whoami) \
    -t "$IMAGE_NAME" \
    .

echo "[3/3] Launching Firefox..."

xhost +SI:localuser:$(whoami) >/dev/null 2>&1 || true

docker run --rm \
    --name "$CONTAINER_NAME" \
    -e DISPLAY="$DISPLAY" \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    "$IMAGE_NAME"
