#!/bin/bash

# A helper function to send the notification
# $1: Title, $2: Icon, $3: Progress (0-100)
notify_user() {
    notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i "$2" "$1" -h int:value:"$3"
}

case $1 in
    # --- VOLUME CONTROLS ---
    vol-up)
        pamixer -i 5
        VOL=$(pamixer --get-volume)
        notify_user "Volume: ${VOL}%" "audio-volume-high" "$VOL"
        ;;
    vol-down)
        pamixer -d 5
        VOL=$(pamixer --get-volume)
        notify_user "Volume: ${VOL}%" "audio-volume-low" "$VOL"
        ;;
    vol-mute)
        pamixer -t
        if $(pamixer --get-mute); then
            notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i "audio-volume-muted" "Muted"
        else
            notify-send -h string:x-canonical-private-synchronous:sys-notify -u low -i "audio-volume-high" "Unmuted"
        fi
        ;;

    mic-mute)
        pamixer --default-source -t
        if $(pamixer --default-source --get-mute); then
            notify-send -h string:x-canonical-private-synchronous:mic-notify -u low -i "microphone-sensitivity-muted" "Microphone Muted"
        else
            notify-send -h string:x-canonical-private-synchronous:mic-notify -u low -i "microphone-sensitivity-high" "Microphone Live"
        fi
        ;;
    
    # --- BRIGHTNESS CONTROLS ---
    bri-up)
        brightnessctl s +5%
        # Get brightness percentage
        BRI=$(brightnessctl -m | cut -d, -f4 | tr -d %)
        notify_user "Brightness: ${BRI}%" "display-brightness-high" "$BRI"
        ;;
    bri-down)
        brightnessctl s 5%-
        BRI=$(brightnessctl -m | cut -d, -f4 | tr -d %)
        notify_user "Brightness: ${BRI}%" "display-brightness-low" "$BRI"
        ;;
    
    # --- MEDIA PLAYBACK ---
    play-pause)
        playerctl play-pause
        STATUS=$(playerctl status)
        notify-send -h string:x-canonical-private-synchronous:media -u low -i "media-playback-start" "Media: $STATUS"
        ;;
    next)
        playerctl next
        notify-send -h string:x-canonical-private-synchronous:media -u low -i "media-skip-forward" "Next Track"
        ;;
    prev)
        playerctl previous
        notify-send -h string:x-canonical-private-synchronous:media -u low -i "media-skip-backward" "Previous Track"
        ;;
    fan-mode)
        # 1. Cycle to the next mode (Quiet -> Balanced -> Performance)
        asusctl profile next
        
        # 2. Get the new profile name and clean the text
        # "Active profile is Performance" -> "Performance"
        PROFILE=$(asusctl profile get | sed 's/Active profile is //')
        
        # 3. Create a lowercase version for the icon name (Performance -> performance)
        ICON_NAME=$(echo "$PROFILE" | tr '[:upper:]' '[:lower:]')
        
        # 4. Send notification (Using a specific ID so it doesn't overlap with volume)
        notify-send -h string:x-canonical-private-synchronous:asus-mode \
                    -u low \
                    -i "power-profile-$ICON_NAME" \
                    "Performance Mode" "$PROFILE"
        ;;
esac