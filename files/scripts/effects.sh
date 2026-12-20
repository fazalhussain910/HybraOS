#!/usr/bin/env bash
# Two KWin effects that almost every popular macOS-style KDE setup uses (Dec 2026 research):
#   Better Blur DX     (GPL-3.0, https://github.com/xarblu/kwin-effects-better-blur-dx)
#                      frosted glass with rounded corners behind the dock, menus and panels
#   KDE Rounded Corners (GPL-3.0, https://github.com/matinlotfali/KDE-Rounded-Corners)
#                      rounds every window's corners and adds a thin outline
# Both are built here against the image's own KWin, so they always match it.
# A failed build does not stop the image: the test step reports it instead.
set -uo pipefail
BLUR_COMMIT=811bce88af12b15be01d1b388dc5174451450362     # v2.6.0, Oct 2026
CORNERS_COMMIT=f6a0864e4fdb2ad237e53a7c96bee91cc7ad7c91  # Dec 2026
BUILD_DEPS="git cmake gcc-c++ extra-cmake-modules kwin-devel libepoxy-devel libdrm-devel wayland-devel
  qt6-qtbase-private-devel qt6-qtdeclarative-devel qt6-qttools-devel kf6-kconfig-devel
  kf6-kconfigwidgets-devel kf6-kcmutils-devel kf6-ki18n-devel kf6-kguiaddons-devel
  kf6-kwindowsystem-devel kf6-kcoreaddons-devel kf6-kglobalaccel-devel kf6-kxmlgui-devel
  kdecoration-devel kf6-kcolorscheme-devel kf6-kwidgetsaddons-devel libX11-devel libxcb-devel"

rpm -qa --qf '%{NAME}\n' | sort > /tmp/fx-before.txt
dnf5 install -y --skip-unavailable $BUILD_DEPS
echo "KWin: $(rpm -q kwin kwin-devel 2>/dev/null | tr '\n' ' ')"

build() { # name repo commit
  local dir="/tmp/fx-$1"
  rm -rf "$dir" && mkdir -p "$dir" && cd "$dir" || return 1
  git init -q && git remote add origin "https://github.com/$2" &&
  git fetch -q --depth 1 origin "$3" && git checkout -q FETCH_HEAD &&
  cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release &&
  cmake --build build --parallel &&
  cmake --install build &&
  install -Dm644 LICENSE "/usr/share/licenses/hybra-third-party/$1/LICENSE"
}

build better-blur-dx   xarblu/kwin-effects-better-blur-dx  "$BLUR_COMMIT"    && echo "Better Blur DX built"   || echo "WARNING: Better Blur DX did not build"
build rounded-corners  matinlotfali/KDE-Rounded-Corners   "$CORNERS_COMMIT" && echo "Rounded Corners built" || echo "WARNING: Rounded Corners did not build"
cd /

rpm -qa --qf '%{NAME}\n' | sort > /tmp/fx-after.txt
NEW=$(comm -13 /tmp/fx-before.txt /tmp/fx-after.txt | tr '\n' ' ')
[ -n "$NEW" ] && dnf5 remove -y $NEW || true

# Never ship a plugin that lost a library when the build tools were removed
for so in $(find /usr/lib64/qt6/plugins/kwin /usr/lib64/qt6/plugins/kwin-x11 \( -name 'better_blur_dx*.so' -o -name 'kwin4_effect_shapecorners*.so' \) 2>/dev/null); do
  if ldd "$so" | grep -q "not found"; then echo "WARNING: $so lost a library, removing it"; rm -f "$so"; fi
done
rm -rf /tmp/fx-*
echo "KWin effects step done"
