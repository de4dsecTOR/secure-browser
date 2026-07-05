#!/bin/bash

PASS="[PASS]"
FAIL="[FAIL]"
WARN="[WARN]"

print_pass() {
    echo "$PASS $1"
}

print_fail() {
    echo "$FAIL $1"
}

print_warn() {
    echo "$WARN $1"
}

print_header() {
    echo
    echo "$PROJECT_NAME"
    echo "Version: $VERSION"
    echo "=============================="
    echo
}
