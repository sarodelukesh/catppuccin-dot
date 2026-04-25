#!/bin/bash

# Change volume
if [[ "$1" == "up" ]]; then
    pamixer -i 5
elif [[ "$1" == "down" ]]; then
    pamixer -d 5
elif [[ "$1" == "mute" ]]; then
    pamixer -t
fi

# Get volume
VOLUME=$(pamixer --get-volume)
MUTED=$(pamixer --get-mute)

# Notification
if [[ "$MUTED" == "true" ]]; then
    notify-send "Volume" "Muted" \
        -h string:x-canonical-private-synchronous:volume \
	-t 2000
else
    notify-send "Volume" "$VOLUME%" \
        -h int:value:$VOLUME \
        -h string:x-canonical-private-synchronous:volume \
	-t 2000
fi
