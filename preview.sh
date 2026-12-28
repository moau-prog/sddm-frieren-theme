#!/bin/bash
# SDDM Theme Preview Script
# This allows you to preview the theme without applying it

THEME_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)" || exit 1

if [ ! -f "$THEME_DIR/metadata.desktop" ]; then
    echo "Error: Theme metadata not found in $THEME_DIR" >&2
    exit 1
fi

if ! command -v sddm-greeter-qt6 &> /dev/null; then
    echo "Error: The Qt 6 SDDM greeter (sddm-greeter-qt6) is required." >&2
    exit 1
fi

exec sddm-greeter-qt6 --test-mode --theme "$THEME_DIR"
