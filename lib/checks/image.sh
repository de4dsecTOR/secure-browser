#!/bin/bash

check_docker_image() {

    docker image inspect "$IMAGE_NAME" >/dev/null 2>&1
}
