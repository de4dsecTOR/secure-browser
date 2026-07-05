#!/bin/bash

repair_privacy_profile() {

    cp "$CONFIG_DIR/balanced.js" \
       "$CONFIG_DIR/${PRIVACY_PROFILE}.js"
}
