# Hybra OS

**The best of every OS. The problems of none.**

Hybra OS is a custom Linux OS by **Fazal Hussain**: Mac-level design, Windows shortcuts,
gaming and Windows apps, developer tools, and a built-in AI agent. It is built with
[BlueBuild](https://blue-build.org) on top of [Bazzite](https://bazzite.gg) (Fedora Atomic).

> Status: **v0.5, early development.** Branding, the macOS-style look (MacTahoe dark theme by
> vinceliuice, a top bar, a floating dock and the Hybra OS wallpaper), Windows-style shortcuts,
> low-RAM defaults, gaming (`hybra game`), Windows programs with Bottles (double-click an `.exe` or
> `hybra run file.exe`), dev tools (VS Code, Node.js, GitHub CLI, `hybra dev setup` for Claude Code)
> and an installer ISO are in. Run `hybra help` and `hybra shortcuts` to see everything.

## Try it (on an existing Bazzite install)

1. Switch to the unsigned image first (this installs the signing keys):
   ```
   sudo bootc switch ghcr.io/fazalhussain910/hybra-os:latest
   systemctl reboot
   ```
2. Then switch to the signed image:
   ```
   sudo bootc switch --enforce-container-sigpolicy ghcr.io/fazalhussain910/hybra-os:latest
   systemctl reboot
   ```
3. Type `hybra` in a terminal.

Going back is always possible: `sudo bootc rollback`, or pick the previous entry in the boot menu.

## How this repo works

| Path | What it is |
|---|---|
| `recipes/recipe.yml` | The recipe: base image + everything we add |
| `files/system/` | Files copied into the OS as-is (`/usr/bin/hybra`, wallpaper, logo) |
| `files/scripts/branding.sh` | Runs during the build (OS name, permissions) |
| `.github/workflows/build.yml` | GitHub builds a new image on every push and every day |
| `cosign.pub` | Public key to verify the images (the private key is a GitHub secret) |

## Verification

```
cosign verify --key cosign.pub ghcr.io/fazalhussain910/hybra-os
```

## Installer ISO

**Download:** [Hybra OS ISO, one file (archive.org)](https://archive.org/download/hybra-os/hybra-os-live-amd64.iso) · [4 parts on GitHub Releases](https://github.com/fazalhussain910/HybraOS/releases/latest) · [all links and the SHA256](docs/DOWNLOAD.md)

The ISO is built by hand from the published image: **Actions > build-iso > Run workflow**. It is
published as a GitHub Release, split into parts under 2 GB each, with `join-on-windows.bat` to
join them back. The ISO steps in `installer/` and `.github/workflows/build-iso.yml` are adapted
from [Bazzite](https://github.com/ublue-os/bazzite) (Apache-2.0).
