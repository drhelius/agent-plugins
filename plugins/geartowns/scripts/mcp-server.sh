#!/bin/sh

for bin in "$GEARTOWNS_BIN" \
    "$(command -v geartowns)" \
    "/Applications/Geartowns.app/Contents/MacOS/geartowns" \
    "$HOME/Applications/Geartowns.app/Contents/MacOS/geartowns" \
    "$HOME/.local/bin/Geartowns.app/Contents/MacOS/geartowns" \
    "$HOME/.local/bin/geartowns"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Geartowns not found. Install it from https://github.com/drhelius/Geartowns or set GEARTOWNS_BIN to its executable." >&2
exit 1
