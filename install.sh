#!/usr/bin/env bash
set -euo pipefail

src="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
plugins_dir="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins"
plugins=(im.menu im.dock im.workspaces)

command -v omarchy >/dev/null || {
  echo "omarchy CLI not found — run this on an Omarchy install." >&2
  exit 1
}

mkdir -p "$plugins_dir"

for plugin in "${plugins[@]}"; do
  mkdir -p "$plugins_dir/$plugin"
  cp -a "$src/$plugin/." "$plugins_dir/$plugin/"
done

# The clones replace the stock plugins, so disable the originals first.
for stock in omarchy.menu omarchy.dock omarchy.workspaces; do
  omarchy plugin disable "$stock" >/dev/null 2>&1 || true
done

for plugin in "${plugins[@]}"; do
  omarchy plugin enable "$plugin" >/dev/null 2>&1 || true
done

echo "Installed: ${plugins[*]}"
echo "Run 'omarchy-restart-shell' to apply."
