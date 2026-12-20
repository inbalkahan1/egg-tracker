#!/bin/bash
# Double-click launcher for the egg & oil detector (Linux).
# A file browser opens to choose the AVI.
# If the app does not start, set PYTHON below to a Python that has OpenCV, numpy, Pillow and tkinter.
PYTHON="${PYTHON:-/home/shirbar/anaconda3/bin/python}"
cd "$(dirname "$(readlink -f "$0")")"
if ! "$PYTHON" -c 'import cv2, numpy, tkinter, PIL.ImageTk' 2>/tmp/egg_detector_error.txt; then
  msg="The egg detector cannot start: $PYTHON is missing OpenCV, numpy, Pillow or tkinter.
Edit PYTHON at the top of Start_Detector.sh.

$(tail -1 /tmp/egg_detector_error.txt)"
  command -v zenity >/dev/null && zenity --error --width=450 --text="$msg" || echo "$msg"
  exit 1
fi
exec "$PYTHON" egg_oil_detector.py "$@"
