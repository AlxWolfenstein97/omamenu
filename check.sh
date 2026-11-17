#!/usr/bin/env bash
# Lightweight self-check for OmaMenu (no shell restart required).
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fail=0
pass() { printf 'ok  %s\n' "$1"; }
bad()  { printf 'FAIL %s\n' "$1"; fail=1; }

[[ -f $here/manifest.json ]] || bad "manifest.json missing"
[[ -f $here/Menu.qml ]] || bad "Menu.qml missing"
[[ -f $here/MenuModel.js ]] || bad "MenuModel.js missing"
[[ -f $here/BarWidget.qml ]] || bad "BarWidget.qml missing"
[[ -f $here/LICENSE ]] || bad "LICENSE missing"
[[ ! -e $here/AppSearch.js ]] || bad "AppSearch.js should come from the shell AppLibrary"

id=$(jq -r '.id // empty' "$here/manifest.json")
[[ $id == io.github.alxwolfenstein97.omamenu ]] || bad "manifest id is '$id'"
cloned=$(jq -r '.omarchy.clonedFrom // empty' "$here/manifest.json")
[[ $cloned == omarchy.menu ]] || bad "clonedFrom is '$cloned'"

rg -q 'component ScrollingLabel' "$here/Menu.qml" || bad "ScrollingLabel missing"
rg -q 'active: row.hasCursor' "$here/Menu.qml" || bad "marquee activation missing"
rg -q 'readonly property var appLibrary' "$here/Menu.qml" || bad "shell appLibrary wiring missing"
rg -q 'searchTerms' "$here/MenuModel.js" || bad "4.5 searchTerms missing"
rg -q 'readMenuJsonc' "$here/MenuModel.js" || bad "4.5 mid-write-safe reader missing"
rg -q 'isDisabled' "$here/MenuModel.js" || bad "4.5 disabled rows missing"
rg -q 'keepMenuRows' "$here/MenuModel.js" || bad "4.5 keepMenuRows missing"
rg -q 'Key_V && \(event.modifiers & Qt.ControlModifier\)' "$here/Menu.qml" \
  || bad "Ctrl+V paste block missing"
rg -q 'Key_Insert && \(event.modifiers & Qt.ShiftModifier\)' "$here/Menu.qml" \
  || bad "Shift+Insert paste block missing"
rg -q 'maximumLength: 1024' "$here/Menu.qml" || bad "filter length cap missing"
rg -q 'acceptedButtons: Qt.MiddleButton' "$here/Menu.qml" \
  || bad "middle-click PRIMARY paste guard missing"

if command -v omarchy-plugin-validate >/dev/null 2>&1; then
  if omarchy-plugin-validate "$here" >/dev/null 2>&1; then
    pass "omarchy-plugin-validate"
  else
    bad "omarchy-plugin-validate"
  fi
fi

[[ $fail -eq 0 ]] && pass "OmaMenu structure"
exit "$fail"
