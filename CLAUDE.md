# Hybra OS: notes for Claude (and anyone helping)

Hybra OS is **Fazal Hussain's personal custom Linux OS**. Tagline: *"The best of every OS. The problems of none."*
It was first called "Agentic OS"; it was renamed to **Hybra OS** on 2026-12-15 because that name was too common.

## Rules (always follow)
- **Never put "The Agentic State" (Fazal's team name) anywhere in this project**: code, docs, videos, website. Credit only "Fazal Hussain".
- Talk to Fazal in **Roman Urdu** (or English if he writes English). Never Hindi/Devanagari script.
- Secrets live only in GitHub Secrets: `SIGNING_SECRET` (cosign key), `IA_ACCESS_KEY` / `IA_SECRET_KEY` (archive.org). Never ask for them, never commit keys.
- Don't claim results that were not measured (e.g. "under 1 GB idle RAM" is a goal until tested on real hardware).
- Keep the repo **public** (free GitHub Actions, free ghcr.io hosting).

## What it is built on
- [BlueBuild](https://blue-build.org) recipe on top of **Bazzite** (`ghcr.io/ublue-os/bazzite:stable`, Fedora Atomic, KDE Plasma 6).
- Image: `ghcr.io/fazalhussain910/hybra-os:latest` (signed with cosign, `cosign.pub` in repo).
- Installed systems update with `bootc` from that image; `hybra rollback` goes back one version.

## Repo map
| Path | What |
|---|---|
| `recipes/recipe.yml` | The OS recipe: packages, files, scripts, first-boot flatpaks, signing |
| `files/scripts/` | Build-time scripts: `desktop-theme.sh` (MacTahoe), `effects.sh` (Better Blur DX, Rounded Corners), `performance.sh`, `dev-tools.sh` (VS Code), `branding.sh` |
| `files/system/` | Files copied into `/` (configs, `hybra` command, wallpaper, logo, look-and-feel) |
| `files/system/usr/bin/hybra` | The `hybra` command (help, update, rollback, mode, game, run, dev, ram, zram, lite…) |
| `files/system/etc/xdg/` | System defaults: kdeglobals, Windows shortcuts (`kglobalshortcutsrc`), kwinrc, baloo off, .exe → Bottles |
| `files/system/usr/share/plasma/look-and-feel/com.hybraos.desktop/` | Default desktop layout: top bar + floating dock |
| `installer/` | Live ISO build files (adapted from Bazzite, Apache-2.0) |
| `.github/workflows/build.yml` | Builds + signs the image on every push |
| `.github/workflows/build-iso.yml` | Manual: builds the ISO, uploads whole ISO to archive.org + split parts to GitHub Releases |
| `docs/ROADMAP.md` | Plan, status, next steps (update it when something ships) |

## How to work
1. Edit files, commit, push to `main` → GitHub builds the image (~6 min). Check: `gh run list -R fazalhussain910/HybraOS`.
2. New ISO only when needed: Actions → **build-iso** → Run workflow (~60 min).
3. Test on real hardware or VirtualBox (EFI on, 4 GB RAM, 64 GB disk). Fazal's laptop: HP EliteBook 745 G6, Ryzen 5 3500U, 8 GB RAM.
4. After shipping a version, update `docs/ROADMAP.md` and the version in `files/system/usr/bin/hybra`, `files/scripts/branding.sh` and `files/system/etc/xdg/kcm-about-distrorc`.

## Brand
- Logo: "Hybrid Helix" (an H made of two infinity loops), `files/system/usr/share/pixmaps/hybra-os-logo.png`.
- Colours: cyan `#43E6D2` → blue `#3D8EF5` → purple `#A65CF3`, dark ground `#05070F`.
- Wordmark font: Orbitron. UI font on the website: Inter Tight.
