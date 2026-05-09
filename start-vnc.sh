#!/bin/bash
set -e

echo "Starting VNC server setup..."

# Create .vnc directory
mkdir -p ~/.vnc

# Set up VNC password - using tigervncpasswd
echo "password" | vncpasswd -f > ~/.vnc/passwd 2>/dev/null || echo "password" > ~/.vnc/passwd
chmod 600 ~/.vnc/passwd

# Start virtual display
echo "Starting Xvfb virtual display..."
Xvfb :1 -screen 0 1280x720x24 -ac -extension GLX +render -noreset &
XVFB_PID=$!

# Wait for X to start
sleep 3

# Check if Xvfb is running
if ! ps -p $XVFB_PID > /dev/null; then
    echo "ERROR: Xvfb failed to start"
    exit 1
fi

# Set display
export DISPLAY=:1

# Start x11vnc
echo "Starting x11vnc..."
x11vnc -display :1 -forever -shared -usepw -rfbport 5901 -noxfixes -noxdamage &
VNC_PID=$!

# Wait a bit for x11vnc to start
sleep 2

# Start XFCE
echo "Starting XFCE desktop..."
startxfce4 &
XFCE_PID=$!

echo "VNC server is running on :1 port 5901"

# Keep the script running
wait $XVFB_PID