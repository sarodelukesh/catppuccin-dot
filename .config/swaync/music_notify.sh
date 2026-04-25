#!/bin/bash

last_title=""

while true; do
    title=$(playerctl metadata xesam:title 2>/dev/null)
    artist=$(playerctl metadata xesam:artist 2>/dev/null)

    current="$artist - $title"

    # Only trigger on real change
    if [[ "$title" != "$last_title" && "$title" != "" ]]; then
        notify-send "Now Playing" "$current" \
            -h string:x-canonical-private-synchronous:music \
            -h int:value:50
        last_title="$title"
    fi

    sleep 2
done
