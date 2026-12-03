#!/bin/sh

for bin in "$GEARDOX_BIN" \
    "$(command -v geardox)" \
    "/Applications/Geardox.app/Contents/MacOS/geardox" \
    "$HOME/Applications/Geardox.app/Contents/MacOS/geardox" \
    "$HOME/.local/bin/Geardox.app/Contents/MacOS/geardox" \
    "$HOME/.local/bin/geardox"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Geardox not found. Install it from https://github.com/drhelius/Geardox or set GEARDOX_BIN to its executable." >&2
exit 1
