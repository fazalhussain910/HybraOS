#!/usr/bin/env bash
# Runs INSIDE the built Hybra OS image and checks that our changes are really there.
# Usage (CI): podman run --rm -v ./tests:/tests:ro IMAGE bash /tests/image-test.sh
set -u
pass=0; fail=0
ok()   { echo "  PASS  $1"; pass=$((pass+1)); }
bad()  { echo "  FAIL  $1"; fail=$((fail+1)); }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }

echo "== Identity"
check "os-release NAME is Hybra OS"        grep -q '^NAME="Hybra OS"' /usr/lib/os-release
check "os-release PRETTY_NAME has Hybra"   grep -q '^PRETTY_NAME="Hybra OS' /usr/lib/os-release
check "home URL is Hybra"                  grep -q 'HOME_URL="https://hybraos.vercel.app"' /usr/lib/os-release
check "system-release says Hybra"          grep -q '^Hybra OS release' /etc/system-release
check "About page name"                    grep -q '^Name=Hybra OS' /etc/xdg/kcm-about-distrorc
check "terminal banner is Hybra"           grep -q 'Welcome to Hybra OS' /usr/share/ublue-os/motd/template.md

echo "== hybra command"
check "hybra is executable"                test -x /usr/bin/hybra
check "hybra help runs"                    env HOME=/tmp/t /usr/bin/hybra help
check "hybra shortcuts runs"               env HOME=/tmp/t /usr/bin/hybra shortcuts
check "hybra version prints"               env HOME=/tmp/t /usr/bin/hybra version
check "version is 1.0"                    bash -c "/usr/bin/hybra version | grep -q 1.0"
check "hybra mode auto runs"               env HOME=/tmp/t /usr/bin/hybra mode auto
check "hybra adapt runs"                   env HOME=/tmp/t2 /usr/bin/hybra adapt
check "hybra drivers runs"                 env HOME=/tmp/t6 /usr/bin/hybra drivers
check "lspci present (drivers check)"      command -v lspci
check "fwupd present (firmware updates)"   command -v fwupdmgr
check "unknown command fails"              bash -c '! env HOME=/tmp/t /usr/bin/hybra no-such-command'
check "hybra layout saves choice"         bash -c 'env HOME=/tmp/t3 /usr/bin/hybra layout windows --yes && grep -qx windows /tmp/t3/.config/hybra/layout'
check "hybra layout rejects bad name"      bash -c '! env HOME=/tmp/t3 /usr/bin/hybra layout bad --yes'
check "Mac layout has desktop widgets"    grep -q 'org.kde.plasma.mediacontroller' /usr/share/plasma/look-and-feel/com.hybraos.desktop/contents/layouts/org.kde.plasma.desktop-layout.js
check "wave dock built"                   test -x /usr/bin/crystal-dock
check "wave dock libraries ok"            bash -c '! ldd /usr/bin/crystal-dock | grep -q "not found"'
check "dock app list is quoted (all icons)" grep -q '^launchers="org.kde.dolphin;' /etc/xdg/crystal-dock/KDE/panel_1.conf
check "debug tool hidden from menu"      grep -q '^NoDisplay=true' /usr/share/applications/org.kde.kdebugsettings.desktop
check "no Bazzite app in menu"           bash -c '! grep -l "^Name=.*Bazzite" /usr/share/applications/*.desktop | xargs -r grep -L "^NoDisplay=true" | grep -q .'
check "Launchpad favorites are Hybra"    grep -q hybra-welcome.desktop /usr/share/plasma/look-and-feel/com.hybraos.desktop/contents/layouts/org.kde.plasma.desktop-layout.js
check "Liquid Glass clock widget"        test -f /usr/share/plasma/plasmoids/com.jaxparrow07.macoswidgets.clock-square/metadata.json
check "Liquid Glass weather widget"      grep -q get.geojs.io /usr/share/plasma/plasmoids/com.jaxparrow07.macoswidgets.weather/contents/ui/main.qml
check "Liquid Glass music widget"        test -f /usr/share/plasma/plasmoids/com.jaxparrow07.macoswidgets.music/metadata.json
check "Tahoe Launcher (Win key menu)"    test -f /usr/share/plasma/plasmoids/TahoeLauncher/metadata.json
check "Qt5Compat for the widgets"        test -d /usr/lib64/qt6/qml/Qt5Compat/GraphicalEffects
check "Control Center widget"            test -f /usr/share/plasma/plasmoids/KdeControlStation/metadata.json
check "widget licenses kept"             test -f /usr/share/plasma/plasmoids/KdeControlStation/LICENSE
check "no Apple fonts shipped"           bash -c 'I=$(fc-match -f %{file} Inter:style=Regular); for f in $(find /usr/share/plasma/plasmoids/com.jaxparrow07.* -type f \( -iname "sf*" -o -iname "ios*" \)); do cmp -s "$f" "$I" || exit 1; done'
check "genie patch in dock"               test -f /usr/share/hybra/crystal-dock-genie.patch
check "genie on in lite mode"             bash -c 'grep -A6 "    lite)" /usr/bin/hybra | grep -q "magiclampEnabled true"'
check "wave dock preset"                  grep -q 'maximumIconSize=80' /etc/xdg/crystal-dock/KDE/appearance.conf
check "wave dock autostart"               test -x /usr/libexec/hybra/dock
check "Launchpad launcher"                test -f /usr/share/applications/hybra-launchpad.desktop
check "Windows layout package"             test -f /usr/share/plasma/look-and-feel/com.hybraos.windows/contents/layouts/org.kde.plasma.desktop-layout.js
check "Welcome app installed"              test -x /usr/bin/hybra-welcome
check "Welcome runs on first login"        grep -q 'hybra-welcome --first-run' /etc/xdg/autostart/hybra-welcome.desktop
check "Welcome in app menu"                test -f /usr/share/applications/hybra-welcome.desktop
check "kdialog installed"                  command -v kdialog
check "Welcome skips when done"            bash -c 'mkdir -p /tmp/t4/.config/hybra && touch /tmp/t4/.config/hybra/welcome-done && env HOME=/tmp/t4 /usr/bin/hybra-welcome --first-run'
check "assistant safety selftest"          env HOME=/tmp/t5 /usr/bin/hybra ask --selftest
check "assistant without key fails nicely" bash -c 'env HOME=/tmp/t5 ANTHROPIC_API_KEY= /usr/bin/hybra ask hi 2>&1 | grep -q "hybra ask --setup"'
check "assistant in app menu"              test -f /usr/share/applications/hybra-assistant.desktop
check "Win+C opens assistant"              grep -q -A1 'hybra-assistant.desktop' /etc/xdg/kglobalshortcutsrc
check "python3 present"                    command -v python3
for c in reset-desktop welcome ask; do
  if grep -q "^  $c)" /usr/bin/hybra; then check "hybra $c exists" true; fi
done

echo "== Look"
check "Hybra look-and-feel"                test -f /usr/share/plasma/look-and-feel/com.hybraos.desktop/metadata.json
check "default look-and-feel is Hybra"     grep -q 'LookAndFeelPackage=com.hybraos.desktop' /etc/xdg/kdeglobals
check "Hybra wallpaper 4K"                 test -f /usr/share/wallpapers/HybraOS/contents/images/3840x2160.jpg
check "logo png"                           test -f /usr/share/pixmaps/hybra-os-logo.png
check "logo icon 256"                      test -f /usr/share/icons/hicolor/256x256/apps/hybra-os-logo.png
check "MacTahoe Plasma theme"              test -d /usr/share/plasma/desktoptheme/MacTahoe-Dark
check "MacTahoe colours"                   test -f /usr/share/color-schemes/MacTahoeDark.colors
check "MacTahoe window buttons"            test -d /usr/share/aurorae/themes/MacTahoe-Dark
check "MacTahoe icons"                     test -f /usr/share/icons/MacTahoe-dark/index.theme
check "MacTahoe cursors"                   test -d /usr/share/icons/MacTahoe-cursors/cursors
check "Kvantum theme"                      test -f /usr/share/Kvantum/MacTahoe/MacTahoeDark.kvconfig
check "No Apple logo on start-here"        sh -c 'f=$(find -L /usr/share/icons/MacTahoe* -name "start-here*.svg"); [ -n "$f" ] && ! grep -lq "M10.356 286.57" $f && grep -lq "data:image/png" $f'
check "Better Blur DX effect"              test -f /usr/lib64/qt6/plugins/kwin/effects/plugins/better_blur_dx.so
check "Rounded Corners effect"             test -f /usr/lib64/qt6/plugins/kwin/effects/plugins/kwin4_effect_shapecorners.so
check "Effects have their libraries"       sh -c '! ldd /usr/lib64/qt6/plugins/kwin/effects/plugins/better_blur_dx.so /usr/lib64/qt6/plugins/kwin/effects/plugins/kwin4_effect_shapecorners.so | grep -q "not found"'
check "Effects licences"                   test -f /usr/share/licenses/hybra-third-party/better-blur-dx/LICENSE
check "Orbit wallpaper"                   test -f /usr/share/wallpapers/HybraOS-Orbit/contents/images/1920x1080.jpg
check "Glass wallpaper"                   test -f /usr/share/wallpapers/HybraOS-Glass/contents/images/1920x1080.jpg
check "Inter font installed"               bash -c 'fc-list | grep -qi "Inter"'
check "login screen wallpaper is Hybra"  grep -q 'wallpapers/HybraOS' /usr/lib/plasmalogin/defaults.conf
check "lock screen wallpaper is Hybra"   grep -q 'wallpapers/HybraOS' /etc/xdg/kscreenlockerrc
check "Hybra login splash"               test -f /usr/share/plasma/look-and-feel/com.hybraos.desktop/contents/splash/Splash.qml
check "boot splash is Hybra"               cmp -s /usr/share/plymouth/themes/spinner/watermark.png /usr/share/hybra/boot-watermark.png

echo "== Friendly app names"
check "Files"                              grep -q '^Name=Files' /usr/share/applications/org.kde.dolphin.desktop
check "Terminal"                           grep -q '^Name=Terminal' /usr/share/applications/org.kde.konsole.desktop
check "Settings"                           grep -q '^Name=Settings' /usr/share/applications/systemsettings.desktop

echo "== Windows shortcuts and .exe"
check "shortcuts file"                     grep -q 'Meta+E' /etc/xdg/kglobalshortcutsrc
check ".exe opens with Bottles"            grep -q 'x-ms-dos-executable=com.usebottles.bottles.desktop' /etc/xdg/mimeapps.list

echo "== Light at login"
check "adaptive mode autostart"            test -f /etc/xdg/autostart/hybra-adapt.desktop
check "file indexer off"                   grep -q 'Indexing-Enabled=false' /etc/xdg/baloofilerc
check "Bazzite Portal not autostarted"     test ! -e /etc/skel/.config/autostart/bazzite-portal.desktop
check "Steam not autostarted"              bash -c '! ls /etc/skel/.config/autostart/steam*.desktop'
check "zram config"                        grep -q 'zram-size = min(ram, 16384)' /etc/systemd/zram-generator.conf

echo "== Developer tools"
for p in kvantum nodejs gh code rsms-inter-fonts; do check "package $p" rpm -q "$p"; done

echo
echo "Result: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
