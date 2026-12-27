#!/usr/bin/env bash
WAYBAR_DIR="$HOME/.config/waybar"

while inotifywait -q -e close_write -r "$WAYBAR_DIR"; do
    pkill -SIGUSR2 waybar
done
