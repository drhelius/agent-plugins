#!/bin/sh

for bin in "$GEARLYNX_BIN" \
    "$(command -v gearlynx)" \
    "/Applications/Gearlynx.app/Contents/MacOS/gearlynx" \
    "$HOME/Applications/Gearlynx.app/Contents/MacOS/gearlynx" \
    "$HOME/.local/bin/Gearlynx.app/Contents/MacOS/gearlynx" \
    "$HOME/.local/bin/gearlynx"
do
    if [ -f "$bin" ] && [ -x "$bin" ]; then
        exec "$bin" --mcp-stdio "$@"
    fi
done

echo "Gearlynx not found. Install it from https://github.com/drhelius/Gearlynx or set GEARLYNX_BIN to its executable." >&2
exit 1
