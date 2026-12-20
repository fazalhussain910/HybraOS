#!/usr/bin/env bash
# Hybra OS look: MacTahoe by vinceliuice (GPL-3.0 / LGPL-3.0), the newest "Liquid Glass"
# style theme and the one most macOS-style KDE setups use in 2026.
# Plasma style, colours, window buttons, Kvantum app style, icons and cursors.
# Runs during the image build. Commits are pinned so builds are repeatable.
set -oue pipefail

WORK=$(mktemp -d)
fetch() { # repo commit dir
  git init -q "$WORK/$3"
  git -C "$WORK/$3" fetch -q --depth 1 "https://github.com/vinceliuice/$1.git" "$2"
  git -C "$WORK/$3" checkout -q FETCH_HEAD
}
fetch MacTahoe-kde        cbf6a1f71b591d143184855d62f6272ce533e7c3 kde
fetch MacTahoe-icon-theme 839848b9a8a38a92a6936e30c4abe35cc6f2546d icons

# Plasma theme, colours, window decorations, Kvantum (installs to /usr/share as root)
(cd "$WORK/kde" && HOME=/tmp ./install.sh -c dark)
# Icons (blue accent) and cursors
(cd "$WORK/icons" && ./install.sh)
(cd "$WORK/icons/cursors" && ./install.sh)

# The icon theme draws the Apple logo for "start-here" (menu button, About page).
# Hybra OS shows its own Helix logo there instead.
LOGO_B64=$(base64 -w0 /usr/share/icons/hicolor/128x128/apps/hybra-os-logo.png)
HYBRA_SVG="<svg xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" width=\"128\" height=\"128\" viewBox=\"0 0 128 128\"><image width=\"128\" height=\"128\" xlink:href=\"data:image/png;base64,${LOGO_B64}\"/></svg>"
find /usr/share/icons/MacTahoe* \( -name 'start-here*' -o -name 'distributor-logo.svg' \) \( -type f -o -type l \) | while read -r f; do
  rm -f "$f"; printf '%s\n' "$HYBRA_SVG" > "${f%.*}.svg"
done

for d in "$WORK/kde" "$WORK/icons"; do
  n=$(basename "$d"); install -Dm644 "$d"/LICENSE* -t "/usr/share/licenses/hybra-third-party/mactahoe-$n/" 2>/dev/null || \
  install -Dm644 "$d"/COPYING -t "/usr/share/licenses/hybra-third-party/mactahoe-$n/" 2>/dev/null || true
done
gtk-update-icon-cache -f /usr/share/icons/MacTahoe-dark >/dev/null 2>&1 || true
rm -rf "$WORK"
echo "Hybra OS desktop theme installed (MacTahoe dark)"
