# qup-chocolatey

Source for the Chocolatey package [`qup-karaoke-engine`](https://community.chocolatey.org/packages/qup-karaoke-engine): QUP Karaoke Engine, karaoke hosting software for KJs (https://qupkaraoke.com).

- `qup-karaoke-engine.nuspec`: package metadata
- `tools/chocolateyInstall.ps1`: downloads the official Windows installer from qupkaraoke.com, checks its SHA-256, and runs it silently (`/S`). The installer is not embedded.
- `tools/chocolateyUninstall.ps1`: runs the uninstaller registered by the installer, silently. QUP is per-user: when this Windows account has no QUP, the uninstall refuses (Chocolatey keeps its record) and its message names `--skip-powershell` for a QUP already removed by hand.

Each release changes only the version in the nuspec and the installer URL + SHA-256 (from `QUPKaraokeEngine-X.Y.Z-SHA256SUMS.txt` on qupkaraoke.com) in `chocolateyInstall.ps1`.

Build locally: `choco pack`
