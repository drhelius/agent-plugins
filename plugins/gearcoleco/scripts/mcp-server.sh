#!/bin/sh

for bin in "$GEARCOLECO_BIN" \
    "$(command -v gearcoleco)" \
    "/Applications/Gearcoleco.app/Contents/MacOS/gearcoleco" \
    "$HOME/Applications/Gearcoleco.app/Contents/MacOS/gearcoleco" \
    "$HOME/.local/bin/Gearcoleco.app/Contents/MacOS/gearcoleco" \
    "$HOME/.local/bin/gearcoleco"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Gearcoleco not found. Install it from https://github.com/drhelius/Gearcoleco or set GEARCOLECO_BIN to its executable." >&2
exit 1
