#!/bin/bash
# ruen-entry.sh - Copy transformed text to clipboard

# Look for ruen-switcher in the system PATH first, then fallback to local directory
if command -v ruen-switcher >/dev/null 2>&1; then
    SWITCHER="ruen-switcher"
else
    DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    SWITCHER="$DIR/ruen-switcher"
fi

# 1. Get the current primary selection (highlighted text)
SELECTED=$(wl-paste -p -n 2>/dev/null)

# 2. If primary is empty, try the clipboard itself
if [ -z "$SELECTED" ]; then
    SELECTED=$(wl-paste -n 2>/dev/null)
fi

# 3. Exit if no text is found
if [ -z "$SELECTED" ]; then
    exit 0
fi

# 4. Transform the text
RESULT=$(echo -n "$SELECTED" | "$SWITCHER")

# 5. Copy the result back to the clipboard
echo -n "$RESULT" | wl-copy

# 6. Notify the user and show the result
notify-send "Transformed:" "$RESULT" --icon=edit-paste --expire-time=3000
