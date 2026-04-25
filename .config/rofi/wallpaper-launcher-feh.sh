#!/bin/bash

WALL_DIR="$HOME/Pictures/wallpapers"

menu() {
    find "$WALL_DIR" -type f \( \
        -iname "*.jpg" -o -iname "*.jpeg" -o \
        -iname "*.png" -o -iname "*.webp" \
    \) | while read -r img; do
        echo -en "$img\0icon\x1f$img\n"
    done
}

chosen=$(menu | rofi -dmenu -i -p "Wallpaper")

echo "CHOSEN: $chosen" >> /tmp/wall.log

[ -z "$chosen" ] && exit 0

feh --bg-fill "$chosen"

echo "EXIT CODE: $?" >> /tmp/wall.logh"
