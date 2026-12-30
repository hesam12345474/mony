#!/bin/bash
sudo apt-get update -y
sudo apt-get install -y xvfb x11vnc fluxbox websockify novnc

# راه‌اندازی Xvfb (صفحه نمایش مجازی)
Xvfb :1 -screen 0 1280x720x24 &
export DISPLAY=:1

# راه‌اندازی VNC
x11vnc -display :1 -nopw -forever -shared -rfbport 5900 &

# راه‌اندازی noVNC (پورت 6080)
websockify --web=/usr/share/novnc 6080 localhost:5900 &
