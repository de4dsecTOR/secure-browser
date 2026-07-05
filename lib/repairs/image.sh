#!/bin/bash

repair_docker_image() {

    echo "[+] Building Docker image..."

    docker build \
        -f "$DOCKER_DIR/Dockerfile" \
        --build-arg UID=$(id -u) \
        --build-arg GID=$(id -g) \
        --build-arg USERNAME=$(whoami) \
        -t "$IMAGE_NAME" \
        "$PROJECT_DIR"
}
