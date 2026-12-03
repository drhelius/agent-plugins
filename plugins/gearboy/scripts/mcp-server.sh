#!/bin/sh

for bin in "$GEARBOY_BIN" \
    "$(command -v gearboy)" \
    "/Applications/Gearboy.app/Contents/MacOS/gearboy" \
    "$HOME/Applications/Gearboy.app/Contents/MacOS/gearboy" \
    "$HOME/.local/bin/Gearboy.app/Contents/MacOS/gearboy" \
    "$HOME/.local/bin/gearboy"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Gearboy not found. Install it from https://github.com/drhelius/Gearboy or set GEARBOY_BIN to its executable." >&2
exit 1
