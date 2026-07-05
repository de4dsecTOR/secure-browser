#!/bin/bash

check_docker_installed() {

    if command -v docker >/dev/null 2>&1; then
        return 0
    fi

    return 1
}

check_docker_daemon() {

    if docker info >/dev/null 2>&1; then
        return 0
    fi

    return 1
}
