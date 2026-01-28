#!/bin/bash

# Run the Omarchy screensaver using random effects from terminaltexteffect.

exit_screensaver() {
  tput cnorm 2>/dev/null || true  # Restore cursor visibility
  pkill -f "uvx.*terminaltexteffects" 2>/dev/null
  pkill -x caffeinate 2>/dev/null
  exit 0
}

# Exit the screensaver on signals and input from keyboard and mouse
trap exit_screensaver SIGINT SIGTERM SIGHUP SIGQUIT

printf '\033]11;rgb:00/00/00\007'  # Set background color to black
tput civis 2>/dev/null || true  # Hide cursor

# Prevent system from sleeping
caffeinate -d -i &
CAFFEINATE_PID=$!

tty=$(tty 2>/dev/null)

# Determine the path to the logo file
LOGO_FILE="${HOME}/.config/omarchy/branding/screensaver.txt"
# Fallback to local logo.txt if config file doesn't exist
if [ ! -f "$LOGO_FILE" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  LOGO_FILE="${SCRIPT_DIR}/logo.txt"
fi

while true; do
  uvx terminaltexteffects -i "$LOGO_FILE" \
    --frame-rate 120 --canvas-width 0 --canvas-height 0 --reuse-canvas --anchor-canvas c --anchor-text c \
    --random-effect --exclude-effects dev_worm \
    --no-eol --no-restore-cursor &

  # Wait for the process to finish, checking for input
  while pgrep -f "uvx.*terminaltexteffects" >/dev/null; do
    if read -n1 -t 1; then
      exit_screensaver
    fi
  done
done