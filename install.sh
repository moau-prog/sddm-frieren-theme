#!/bin/bash
# SDDM Frieren Theme Installation Script
# Copyright (c) 2026 moau-prog
# Licensed under GPL-3.0-or-later
# https://github.com/moau-prog

set -e

THEME_NAME="sddm-frieren-theme"
THEME_DIR="/usr/share/sddm/themes/${THEME_NAME}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "  SDDM Frieren Theme Installer"
echo "  Copyright (c) 2026 moau-prog"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Error: This script must be run as root (use sudo)"
    exit 1
fi

# Check if SDDM is installed
if ! command -v sddm &> /dev/null; then
    echo "Error: SDDM is not installed on your system"
    echo "Please install SDDM first: sudo pacman -S sddm (Arch) or sudo apt install sddm (Debian/Ubuntu)"
    exit 1
fi

if ! command -v sddm-greeter-qt6 &> /dev/null; then
    echo "Error: This theme requires the Qt 6 SDDM greeter (sddm-greeter-qt6)."
    exit 1
fi

# Backup existing theme if it exists
if [ -d "$THEME_DIR" ]; then
    echo "Backing up existing theme..."
    THEME_BACKUP=$(mktemp -d "${THEME_DIR}.backup.XXXXXX")
    mv -T -- "$THEME_DIR" "$THEME_BACKUP"
fi

# Create theme directory
echo "Installing theme to $THEME_DIR..."
mkdir -p "$THEME_DIR"

# Copy theme files
cp -r "$SCRIPT_DIR"/* "$THEME_DIR/"

# Set correct permissions
chown -R root:root "$THEME_DIR"
chmod -R 755 "$THEME_DIR"

# Update SDDM configuration
SDDM_CONF="/etc/sddm.conf.d/sddm.conf"
mkdir -p /etc/sddm.conf.d

if [ -f "$SDDM_CONF" ]; then
    CONF_BACKUP=$(mktemp "${SDDM_CONF}.backup.XXXXXX")
    cp -p -- "$SDDM_CONF" "$CONF_BACKUP"
    CONF_TARGET=$(readlink -f -- "$SDDM_CONF")
    TEMP_CONF=$(mktemp "${CONF_TARGET}.XXXXXX")
    trap 'rm -f -- "$TEMP_CONF"' EXIT
    awk -v theme="$THEME_NAME" '
        /^[[:blank:]]*\[/ {
            if (in_theme && !has_current)
                print "Current=" theme
            in_theme = ($0 ~ /^[[:blank:]]*\[Theme\][[:space:]]*$/)
            if (in_theme)
                found_theme = 1
            has_current = 0
        }
        in_theme && /^[[:blank:]]*Current[[:blank:]]*=/ {
            if (!has_current)
                print "Current=" theme
            has_current = 1
            next
        }
        { print }
        END {
            if (!found_theme)
                print "\n[Theme]"
            if (!found_theme || (in_theme && !has_current))
                print "Current=" theme
        }
    ' "$SDDM_CONF" > "$TEMP_CONF"
    chmod --reference="$SDDM_CONF" "$TEMP_CONF"
    chown --reference="$SDDM_CONF" "$TEMP_CONF"
    mv -- "$TEMP_CONF" "$CONF_TARGET"
    trap - EXIT
else
    printf '[Theme]\nCurrent=%s\n' "$THEME_NAME" > "$SDDM_CONF"
fi

echo ""
echo "=========================================="
echo "  Installation Complete!"
echo "=========================================="
echo ""
echo "The Frieren theme has been installed successfully."
echo "The theme will be applied on next boot or when SDDM restarts."
echo ""
echo "To apply immediately, restart SDDM:"
echo "  sudo systemctl restart sddm"
echo ""
echo "WARNING: This will log you out of your current session!"
echo ""
echo "To customize the theme, edit:"
echo "  $THEME_DIR/Themes/theme.conf"
echo ""
echo "=========================================="
echo "  Copyright (c) 2026 moau-prog"
echo "  Licensed under GPL-3.0-or-later"
echo "=========================================="
