# Hybra OS roadmap

Goal: one OS with Mac-level looks, Windows-style shortcuts, console-level gaming, Windows .exe support,
a great developer setup and a built-in AI agent, all light enough for an 8 GB laptop.

## Done
| Version | What shipped |
|---|---|
| v0.1 | BlueBuild recipe on Bazzite, branding, `hybra` command (info, update, rollback, status, clean), signing |
| v0.2 | macOS-style look: WhiteSur dark theme, top bar with global menu, floating centred dock, wallpaper |
| v0.3 | Windows shortcuts (Win+E, Win+D, Win+L, Win+I, Win+R, Win+Tab, Win+↑/↓, Win+Shift+S, Ctrl+Shift+Esc, Ctrl+Alt+T…), `hybra mode beauty/balanced/performance`, `hybra shortcuts`, `hybra fix`, apps commands |
| v0.4 | Low RAM: zram = RAM size (zstd), memory sysctls, Baloo off, background extras off, `hybra lite on/off`, `hybra boot`, `hybra zram zstd/lz4` |
| v0.5 | Gaming (`hybra game`), .exe → Bottles (`hybra run`), VS Code + Node.js + GitHub CLI, `hybra dev setup` (Claude Code), apps installed on first boot, installer ISO (archive.org + GitHub Releases) |
| rename | Agentic OS → **Hybra OS**, new Hybrid Helix logo and wallpaper (2026-12-15) |
| v0.6 | Hybra everywhere (os-release, boot menu name, About, icons, terminal banner, fastfetch logo), Bazzite Portal/announcements off, Steam no longer autostarts, **adaptive modes** (`hybra mode auto`: lite <6 GB, balanced <12 GB, turbo 16 GB+), installer RAM check 3.5 GB with Continue anyway. Target: smooth interface on 4 GB |
| v0.7 | Hybra wallpaper on the login and lock screens, Hybra login splash (logo on dark), `hybra reset-desktop` (puts back top bar, dock, Launchpad), Prism Launcher (Minecraft Java) on first boot, automatic image tests after every build |
| v0.8 | **Hybra Welcome** on first login (layout Mac/Windows, speed mode, extra apps, assistant setup; reopen from the app menu or `hybra welcome`), Windows-style layout (`hybra layout windows`) |
| v0.9 | **Hybra Assistant**: `hybra ask "…"` in the terminal and a Win + C popup. Uses the user's own Anthropic API key (saved only on the PC, `hybra ask --setup`). Suggests `hybra` commands and runs them only after a yes; raw shell commands are never run |
| v1.0 | All planned features in one build: version 1.0 everywhere, user guide (`docs/GUIDE.md`), 60+ automatic checks pass on every build. **Release candidate**: still needs testing on real hardware before it is called stable |

## Now: real-hardware testing of v1.0 (needs Fazal)
- [ ] Install once (Live USB or dual boot) on the EliteBook.
- [ ] Record a short video of anything wrong (look, speed, apps, games, Welcome, Win + C) and send it.
- [ ] Measure idle RAM (`hybra info`) in lite / balanced mode; only then write numbers on the website.
- [ ] Each fix ships as an update (`hybra update`), no reinstall needed.

## After v1.0
- v1.0.1: Mac-style desktop widgets (clock + weather tiles, music player below), Spotlight-style search in the middle of the screen (Alt+Space / Win+R). `hybra drivers` (checks every device has a driver, finds firmware updates online) and `hybra drivers update` (installs firmware + system driver updates). Wave dock (Crystal Dock).
- v1.1 (Dec 2026, from research of the most popular macOS-style KDE setups): MacTahoe theme, icons and cursors (replaces WhiteSur); Better Blur DX frosted glass with rounded corners; KDE Rounded Corners on every window. Glass is off in lite (4 GB) and gaming modes; rounded corners stay on except in gaming mode. Smoothness on real hardware still to be measured.

## Later (after v1.0)
- Remaining installer screens that still say Bazzite.
- Hybra sounds and icon accents.

## Third-party software inside Hybra OS
- Wave dock: [Crystal Dock](https://github.com/dangvd/crystal-dock) by Viet Dang, GPL-3.0, built from source at a pinned commit.

- Desktop widgets: [Liquid Glass KDE Widgets](https://github.com/jaxparrow07/liquidglass-kde-widgets) by Jack Faith, GPL-3.0 (clock, weather, music). Hybra changes: weather finds the city by itself; bundled Apple SF fonts replaced by Inter.
- Control Center: [KDE Control Station](https://github.com/EliverLara/kde-control-station) by Eliver Lara, GPL-3.0.
- App launcher (Win key): [Tahoe Launcher](https://github.com/EliverLara/TahoeLauncher) by Eliver Lara, GPL.
- Look: [MacTahoe KDE theme](https://github.com/vinceliuice/MacTahoe-kde) and [MacTahoe icons + cursors](https://github.com/vinceliuice/MacTahoe-icon-theme) by Vince Liuice, GPL-3.0 / LGPL-3.0. Hybra change: the Apple logo icon is replaced by the Hybra logo.
- Frosted glass: [Better Blur DX](https://github.com/xarblu/kwin-effects-better-blur-dx) by Xarblu and contributors (fork of KWin blur and Better Blur by taj-ny), GPL-3.0.
- Rounded window corners: [KDE Rounded Corners](https://github.com/matinlotfali/KDE-Rounded-Corners) by Matin Lotfaliei, GPL-3.0.
