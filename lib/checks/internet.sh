#!/bin/bash

check_internet() {

    ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1
}
