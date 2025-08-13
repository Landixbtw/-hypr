#!/bin/bash

# Specify the path to your desired wallpaper
WALLPAPER="$HOME/Bilder/wallpapers/pastel-window.png"

# Check if the wallpaper file exists
if [[ ! -f "$WALLPAPER" ]]; then
    echo "The specified wallpaper does not exist: $WALLPAPER"
    exit 1
fi

# Start the swww daemon if it's not already running
if ! pgrep -x "swww" > /dev/null; then
    swww &
    sleep 2 # Give swww a moment to start up
fi

# Apply the wallpaper using swww
swww img "$WALLPAPER"

echo "Wallpaper set to $WALLPAPER"

