#!/usr/bin/env bash
#
# OmaMenu installer. Enables this menu clone.
# Omarchy parks stock omarchy.menu via clonedFrom — we do not disable other
# user plugins (e.g. a local alex.menu clone) without consent.
#
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
plugin_id="io.github.alxwolfenstein97.omamenu"

note() { printf 'omamenu: %s\n' "$1"; }

chmod 644 "$here"/*.qml "$here"/*.js "$here"/manifest.json "$here"/LICENSE 2>/dev/null || true
chmod 755 "$here"/install.sh "$here"/uninstall.sh "$here"/check.sh 2>/dev/null || true

omarchy-shell -q shell rescanPlugins >/dev/null 2>&1 || true

if command -v omarchy >/dev/null 2>&1; then
  omarchy plugin enable "$plugin_id" >/dev/null 2>&1 || true
fi

omarchy-shell -q shell rescanPlugins >/dev/null 2>&1 || true
omarchy-shell -q omarchy.menu refresh >/dev/null 2>&1 || true

note "done — the Omarchy menu now opens as OmaMenu (scrolling labels)"
note "stock omarchy.menu stays disabled while this clone is enabled"
note "if you also have a personal menu clone enabled, disable it yourself"
exit 0
