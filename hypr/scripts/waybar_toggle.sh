#!/bin/bash

if pgrep -x "waybar" > /dev/null; then
    echo "Stopping Waybar and Applets..."
    killall waybar

    killall nm-applet       # Network Manager
    killall blueman-applet  # Bluetooth
else
    echo "Starting Waybar and Applets..."

    nm-applet --indicator &
    blueman-applet & 
    waybar &
    
fi