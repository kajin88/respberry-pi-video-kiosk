# Raspberry Pi Video Kiosk

This project provides a simple, robust solution for turning a Raspberry Pi into a video kiosk. It uses a bash script to play a video file in an infinite loop using **VLC (`cvlc`)**, ensuring seamless playback without on-screen displays. It also includes a systemd service configuration to automatically start the video player on boot.

## Features

- **Auto-start on boot**: Uses systemd to launch immediately after the desktop is ready.
- **Crash recovery**: Automatically restarts the video player if it exits unexpectedly.
- **Seamless Looping**: Configured to loop the video file continuously.
- **Fullscreen**: Hides the OS interface and fills the screen.

## Prerequisites

- Raspberry Pi running Raspberry Pi OS (Bullseye or Bookworm recommended).
- **VLC Media Player** installed (usually pre-installed: `sudo apt install vlc`).
- A video file located at `/home/pi/videos/promo.mp4`.
- The Raspberry Pi must be configured to **boot into Desktop** (not CLI), as VLC requires a window system.

## Installation Instructions

You can install this project either remotely (from your Mac/PC) or directly on the Raspberry Pi if you have a monitor and keyboard attached.

### Option 1: Remote Installation (via SSH)
*Use this if you are on a Mac/PC and want to send files to the Pi over the network.*

1.  **Transfer Files**: Use `scp` to copy the files to your Pi.
    ```bash
    # Replace <raspberry-pi-ip> with your Pi's IP address
    scp play_video.sh video-kiosk.service pi@<raspberry-pi-ip>:/home/pi/
    ```
2.  **Connect**: SSH into your Raspberry Pi.
    ```bash
    ssh pi@<raspberry-pi-ip>
    ```
3.  **Proceed to "Final Setup" below.**

### Option 2: Direct Installation (Monitor & Keyboard)
*Use this if you are logged into the Raspberry Pi OS desktop directly.*

1.  **Open Terminal**: Open the "Terminal" application on your Raspberry Pi.
2.  **Get the Files**: 
    *   If you have this repo on the Pi, just navigate to the folder.
    *   OR create the files manually in `/home/pi/` using a text editor (like `nano` or `mousepad`) and paste the content.
3.  **Proceed to "Final Setup" below.**

### Final Setup (Common Steps)
*Run these commands in the Raspberry Pi terminal (either via SSH or directly).*

1.  **Make the script executable**:
    ```bash
    chmod +x /home/pi/play_video.sh
    ```

2.  **Prepare Video Directory**:
    ```bash
    mkdir -p /home/pi/videos
    # Ensure your video file is placed here and named 'promo.mp4'
    ```

3.  **Install the Service**:
    Move the service file to the systemd directory and set permissions.
    ```bash
    sudo mv /home/pi/video-kiosk.service /etc/systemd/system/
    sudo chown root:root /etc/systemd/system/video-kiosk.service
    ```

4.  **Enable and Start**:
    Reload systemd, enable the service on boot, and start it now.
    ```bash
    sudo systemctl daemon-reload
    sudo systemctl enable video-kiosk.service
    sudo systemctl start video-kiosk.service
    ```

## Management

To **stop** the kiosk:
```bash
sudo systemctl stop video-kiosk.service
```

To **restart** the kiosk:
```bash
sudo systemctl restart video-kiosk.service
```

To **check the status** (useful for debugging):
```bash
sudo systemctl status video-kiosk.service
```

## Configuration

### Changing the Video File
Edit `/home/pi/play_video.sh` and change the `VIDEO_FILE` variable:
```bash
VIDEO_FILE="/home/pi/videos/your-new-video.mp4"
```

### Audio Output
VLC usually handles audio automatically. If you need to force a specific output, you can add `--aout alsa` or similar flags to the `cvlc` command in `play_video.sh`.

### Screen Blanking (Sleep Mode)
If the screen goes black after a few minutes, you may need to disable screen blanking in the Raspberry Pi Configuration (`sudo raspi-config` -> Display Options -> Screen Blanking -> No).
