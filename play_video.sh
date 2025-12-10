#!/bin/bash

# Path to the video file
VIDEO_FILE="/home/pi/videos/promo.mp4"

# Hide the mouse cursor (requires 'unclutter' to be installed, optional but recommended)
# unclutter -idle 0 &

# Infinite loop to restart the player if it crashes or exits
while true; do
    if [ -f "$VIDEO_FILE" ]; then
        # cvlc options:
        # --fullscreen          : Start in fullscreen mode
        # --loop                : Loop the video indefinitely
        # --no-video-title-show : Do not display the filename overlay at the start
        # --no-osd              : Disable On Screen Display elements
        # --quiet               : Reduce log output
        # -I dummy              : Run without a GUI interface (headless mode)
        cvlc --fullscreen --loop --no-video-title-show --no-osd --quiet -I dummy "$VIDEO_FILE"
    else
        echo "Video file not found: $VIDEO_FILE"
        sleep 5
    fi
    
    # Wait a moment before restarting if the player exits unexpectedly
    sleep 2
done
