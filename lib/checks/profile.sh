#!/bin/bash

check_privacy_profile() {

    [ -f "$CONFIG_DIR/${PRIVACY_PROFILE}.js" ]
}
