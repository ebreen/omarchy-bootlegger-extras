#!/usr/bin/env bash
# Companion installer for the Bootlegger Omarchy theme's optional Quickshell
# plugins & live 10-pressing re-inker:
#   - Record Crate bar deck (`ebreen.bootlegger`)
#   - Liquid-Light GLSL projector & obi-strip stamp (`ebreen.bootlegger-stage`)
#   - `bootlegger-switch` CLI + reversible enter/leave hooks
#
# Prerequisite: install the base theme first:
#   omarchy theme install https://github.com/ebreen/omarchy-bootlegger-theme
#
# Usage:
#   ./install.sh            Install & enable companion plugins
#   ./install.sh --remove   Cleanly remove companion plugins and hooks

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

HUB="$HOME/.config/omarchy/bootlegger"
PLUGINS="$HOME/.config/omarchy/plugins"
HOOKS="$HOME/.config/omarchy/hooks/theme-set.d"
BIN="$HOME/.local/bin"

if [[ "${1:-}" == "--remove" || "${1:-}" == "--uninstall" ]]; then
  echo "Removing Bootlegger companion plugins and hooks..."
  rm -f "$HOOKS/86-bootlegger" "$HOOKS/98-bootlegger" "$BIN/bootlegger-switch"
  rm -rf "$PLUGINS/ebreen.bootlegger" "$PLUGINS/ebreen.bootlegger-stage" "$HUB"
  echo "Done. Run 'omarchy theme set <other-theme>' and 'omarchy restart shell' if needed."
  exit 0
fi

echo "Installing Bootlegger companion hub, Record Crate, and Liquid-Light stage..."
mkdir -p "$HUB" "$PLUGINS" "$HOOKS" "$BIN"

cp -a "$SCRIPT_DIR/bootlegger/." "$HUB/"
chmod +x "$HUB"/*.py
ln -sf "$HUB/switch_stop.py" "$BIN/bootlegger-switch"

rm -rf "$PLUGINS/ebreen.bootlegger" "$PLUGINS/ebreen.bootlegger-stage"
cp -a "$SCRIPT_DIR/plugins/ebreen.bootlegger" "$PLUGINS/ebreen.bootlegger"
cp -a "$SCRIPT_DIR/plugins/ebreen.bootlegger-stage" "$PLUGINS/ebreen.bootlegger-stage"

# Compile shader locally if Qt6 qsb is present (precompiled .qsb is also included)
if [[ -x /usr/lib/qt6/bin/qsb ]]; then
  /usr/lib/qt6/bin/qsb --glsl "100 es,120,150,330" --hlsl 50 --msl 12 \
    -o "$PLUGINS/ebreen.bootlegger-stage/shaders/liquid.frag.qsb" \
    "$PLUGINS/ebreen.bootlegger-stage/shaders/liquid.frag"
fi

cat > "$HOOKS/86-bootlegger" <<'EOF'
#!/bin/bash
python3 "$HOME/.config/omarchy/bootlegger/desktop.py" pre "${1:-}" || true
EOF
cat > "$HOOKS/98-bootlegger" <<'EOF'
#!/bin/bash
python3 "$HOME/.config/omarchy/bootlegger/desktop.py" post "${1:-}" || true
EOF
chmod +x "$HOOKS/86-bootlegger" "$HOOKS/98-bootlegger"

# Regenerate stops.json with the local user's $HOME paths
python3 "$HUB/build.py" red-rocks-22

echo ""
echo "Installed! Activate with:"
echo "  omarchy theme set bootlegger"
echo "  omarchy restart shell"
echo ""
echo "Then click 'RED ROCKS ’22' in the top bar or run: bootlegger-switch --list"
