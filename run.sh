#!/bin/bash
set -e

IMAGE="secure-browser"

echo "[+] Building image..."
docker build -t "$IMAGE" .

echo "[+] Launching Firefox..."

xhost +SI:localuser:$(whoami) >/dev/null 2>&1

docker run --rm \
    --name secure-browser \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    "$IMAGE"
