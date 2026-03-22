#!/bin/bash

detect_os() {
    if [[ "$(uname)" == "Darwin" ]]; then
        export OS="macos"
    elif [ -f /etc/os-release ]; then
        . /etc/os-release
        export OS="${ID}"
    else
        echo "Cannot detect OS: /etc/os-release not found" >&2
        exit 1
    fi
}

pkg_update() {
    case "$OS" in
        arch)   sudo pacman -Syu --noconfirm ;;
        macos)  brew update ;;
        *)      sudo apt update ;;
    esac
}

pkg_install() {
    case "$OS" in
        arch)   sudo pacman -S --noconfirm --needed "$@" ;;
        macos)  brew install "$@" ;;
        *)      sudo apt install -y "$@" ;;
    esac
}

aur_install() {
    yay -S --noconfirm "$@"
}

confirm() {
    local reply
    read -r -n 1 -p "$1 [y/N] " reply
    echo ""
    [[ "${reply,,}" == "y" ]]
}

detect_os
