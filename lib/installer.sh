#!/bin/bash
set -Eeuo pipefail

########################################
# Install Launcher
########################################

install_launcher() {

    local SOURCE="$BIN_DIR/secure-browser"
    local SYSTEM_TARGET="/usr/local/bin/secure-browser"
    local USER_TARGET="$HOME/.local/bin/secure-browser"

    ########################################
    # Already Installed?
    ########################################

    if command -v secure-browser >/dev/null 2>&1; then
        print_pass "Launcher already available."

        local CURRENT_PATH
        CURRENT_PATH="$(command -v secure-browser)"

        echo "Location: $CURRENT_PATH"

        return 0
    fi

    ########################################
    # Install System-Wide
    ########################################

    echo
    read -rp "Install Secure Browser system-wide? [Y/n] " ANSWER

    ANSWER="${ANSWER:-Y}"

    if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

        if command -v sudo >/dev/null 2>&1; then

            echo
            echo "Installing to /usr/local/bin..."

            sudo mkdir -p /usr/local/bin

            sudo ln -sf \
                "$SOURCE" \
                "$SYSTEM_TARGET"

            print_pass "Installed launcher."

            return 0

        else

            print_warn "sudo not found."

        fi

    fi

    ########################################
    # User Installation
    ########################################

    echo
    echo "Installing to ~/.local/bin..."

    mkdir -p "$HOME/.local/bin"

    ln -sf \
        "$SOURCE" \
        "$USER_TARGET"

    print_pass "Installed launcher."

    ########################################
    # PATH Check
    ########################################

    if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then

        echo
        print_warn "~/.local/bin is not in your PATH."
        echo
        echo "Add this line to your shell configuration:"
        echo
        echo 'export PATH="$HOME/.local/bin:$PATH"'
        echo

    else

        print_pass "Launcher is available in PATH."

    fi
}
