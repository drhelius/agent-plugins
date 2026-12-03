#!/bin/sh

for bin in "$GEARSYSTEM_BIN" \
    "$(command -v gearsystem)" \
    "/Applications/Gearsystem.app/Contents/MacOS/gearsystem" \
    "$HOME/Applications/Gearsystem.app/Contents/MacOS/gearsystem" \
    "$HOME/.local/bin/Gearsystem.app/Contents/MacOS/gearsystem" \
    "$HOME/.local/bin/gearsystem"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Gearsystem not found. Install it from https://github.com/drhelius/Gearsystem or set GEARSYSTEM_BIN to its executable." >&2
exit 1
