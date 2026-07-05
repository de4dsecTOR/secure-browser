#!/bin/bash

check_display() {

    [ -n "${DISPLAY:-}" ]
}
