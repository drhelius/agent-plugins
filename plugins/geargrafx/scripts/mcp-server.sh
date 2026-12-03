#!/bin/sh

for bin in "$GEARGRAFX_BIN" \
    "$(command -v geargrafx)" \
    "/Applications/Geargrafx.app/Contents/MacOS/geargrafx" \
    "$HOME/Applications/Geargrafx.app/Contents/MacOS/geargrafx" \
    "$HOME/.local/bin/Geargrafx.app/Contents/MacOS/geargrafx" \
    "$HOME/.local/bin/geargrafx"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Geargrafx not found. Install it from https://github.com/drhelius/Geargrafx or set GEARGRAFX_BIN to its executable." >&2
exit 1
