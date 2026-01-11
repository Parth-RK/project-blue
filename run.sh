#!/bin/bash

# Set a VNC password
mkdir -p ~/.vnc
echo "$VNC_PW" | vncpasswd -f > ~/.vnc/passwd
chmod 600 ~/.vnc/passwd

# Start the VNC server in the background
# -localhost no : Allows connections from outside the container
# -geometry : Sets the screen resolution
# -depth : Sets the color depth
vncserver :1 -localhost no -geometry $RESOLUTION -depth 24

# Start the noVNC web server and WebSocket proxy
# The default port for Hugging Face Spaces is 7860
# --vnc localhost:5901 : Tells noVNC where the VNC server is running (display :1 is on port 5901)
# --listen 7860 : The port for the web interface
/usr/share/novnc/utils/launch.sh --vnc localhost:5901 --listen 7860