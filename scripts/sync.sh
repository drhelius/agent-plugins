#!/usr/bin/env bash

set -euo pipefail

OWNER="drhelius"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MARKETPLACE="$ROOT/.claude-plugin/marketplace.json"
TEMPLATES="$ROOT/templates"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

render() {
    sed -e "s|{{NAME_LOWER}}|$NAME_LOWER|g" \
        -e "s|{{NAME_UPPER}}|$NAME_UPPER|g" \
        -e "s|{{NAME_ENV}}|$NAME_ENV|g" \
        -e "s|{{VERSION}}|$VERSION|g" \
        -e "s|{{DESCRIPTION}}|$DESCRIPTION|g" \
        "$TEMPLATES/$1" > "$2"
}

sync_plugin() {
    NAME_LOWER="$1"
    NAME_UPPER="$(printf '%s' "${NAME_LOWER:0:1}" | tr '[:lower:]' '[:upper:]')${NAME_LOWER:1}"
    NAME_ENV="$(printf '%s' "$NAME_LOWER" | tr '[:lower:]' '[:upper:]')"
    DESCRIPTION="$(jq -r --arg name "$NAME_LOWER" '.plugins[] | select(.name == $name) | .description' "$MARKETPLACE")"

    if [[ -z "$DESCRIPTION" ]]; then
        echo "$NAME_LOWER is not in $MARKETPLACE" >&2
        exit 1
    fi

    VERSION="$(gh api "repos/$OWNER/$NAME_UPPER/releases/latest" --jq .tag_name)"

    local src="$TMP/$NAME_LOWER"
    git init -q "$src"
    git -C "$src" sparse-checkout set skills
    git -C "$src" fetch -q --depth 1 --filter=blob:none "https://github.com/$OWNER/$NAME_UPPER.git" "refs/tags/$VERSION"
    git -C "$src" -c advice.detachedHead=false checkout -q FETCH_HEAD

    local dir="$ROOT/plugins/$NAME_LOWER"
    rm -rf "$dir"
    mkdir -p "$dir/.claude-plugin" "$dir/scripts" "$dir/skills"

    local skill
    local count=0
    for skill in "$src"/skills/*; do
        if [[ -f "$skill/SKILL.md" ]]; then
            cp -R "$skill" "$dir/skills/"
            count=$((count + 1))
        fi
    done

    if [[ "$count" -eq 0 ]]; then
        echo "$NAME_UPPER $VERSION has no skills" >&2
        exit 1
    fi

    cp "$src/LICENSE" "$dir/LICENSE"
    render plugin.json.template "$dir/plugin.json"
    render mcp.json.template "$dir/mcp.json"
    render claude-plugin.json.template "$dir/.claude-plugin/plugin.json"
    render mcp-server.sh.template "$dir/scripts/mcp-server.sh"
    chmod 755 "$dir/scripts/mcp-server.sh"
    jq empty "$dir/plugin.json" "$dir/mcp.json" "$dir/.claude-plugin/plugin.json"

    echo "$NAME_LOWER $VERSION ($count skills)"
}

if [[ "$#" -gt 0 ]]; then
    PLUGINS=("$@")
else
    PLUGINS=($(jq -r '.plugins[].name' "$MARKETPLACE"))
fi

for plugin in "${PLUGINS[@]}"; do
    sync_plugin "$plugin"
done
