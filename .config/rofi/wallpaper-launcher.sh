#!/bin/bash

# Directory containing wallpapers
WALL_DIR="$HOME/Pictures/wallpapers"

# Rofi theme (optional)

# Transition settings
TRANSITION="grow"
DURATION="1.2"

# Generate list with icons
menu() {
    find "$WALL_DIR" -type f \( \
        -iname "*.jpg" -o -iname "*.jpeg" -o \
        -iname "*.png" -o -iname "*.webp" \
    \) | while read -r img; do
        echo -en "$(basename "$img")\0icon\x1f$img\n"
    done
}

# Launch rofi
chosen=$(menu | rofi -dmenu \
    -i -p "Wallpaper")

# Exit if nothing selected
[ -z "$chosen" ] && exit 0

# Resolve full path
full_path=$(find "$WALL_DIR" -type f -iname "$chosen")

# Set wallpaper with transition
awww img "$full_path" \
    --transition-type "any" \
    --transition-duration "2"
