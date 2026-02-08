#!/bin/bash

# Define the config file
CONFIG="$HOME/.config/hypr/hyprland.conf"

# Check if XWayland is currently enabled in the config
if grep -q "xwayland:enabled = true" "$CONFIG"; then
    # It's ON, so turn it OFF
    sed -i 's/xwayland:enabled = true/xwayland:enabled = false/' "$CONFIG"
    notify-send -u low "System" "XWayland Disabled"
else
    # It's OFF, so turn it ON
    sed -i 's/xwayland:enabled = false/xwayland:enabled = true/' "$CONFIG"
    notify-send -u low "System" "XWayland Enabled"
fi

# Reload Hyprland to apply changes
hyprctl reload
