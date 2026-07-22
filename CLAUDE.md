# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

`cgos-defaults` is an Arch Linux package (AUR-style PKGBUILD) that ships the base shell configuration and branding for CanadianGamer OS (CGOS). It installs:

- `/etc/skel/.zshrc` and `/root/.zshrc` — zsh prompt and LS_COLORS config
- `/etc/skel/.zprofile` and `/root/.zprofile` — sources the aliases profile
- `/etc/skel/.bashrc` and `/root/.bashrc` — bash prompt and LS_COLORS config (mirrors zsh config)
- `/etc/skel/.bash_profile` and `/root/.bash_profile` — sources the aliases profile
- `/etc/profile.d/cg-aliases.sh` — the `cg` pacman wrapper function

The `.install` script appends the `[cgos]` custom repo block to `/etc/pacman.conf` on install/upgrade, and copies `bashrc`/`bash_profile` into `/etc/skel/` (those paths are owned by the `bash` package, so they can't be claimed directly via pacman's file list — see `cgos-defaults.install`).

## Building the package

```sh
makepkg -si          # build and install locally
makepkg --printsrcinfo > .SRCINFO   # regenerate .SRCINFO if publishing to AUR
```

After changing any source file, update `sha256sums` in `PKGBUILD` or keep them as `'SKIP'` for local dev.

## Package structure

| File | Installed to |
|------|-------------|
| `zshrc` | `/etc/skel/.zshrc`, `/root/.zshrc` |
| `zprofile` | `/etc/skel/.zprofile`, `/root/.zprofile` |
| `bashrc` | `/root/.bashrc` (direct); `/usr/share/cgos-defaults/bashrc` → copied to `/etc/skel/.bashrc` by `.install` |
| `bash_profile` | `/root/.bash_profile` (direct); `/usr/share/cgos-defaults/bash_profile` → copied to `/etc/skel/.bash_profile` by `.install` |
| `cg-aliases.sh` | `/etc/profile.d/cg-aliases.sh` |

`cgos-defaults.install` runs `post_install`/`post_upgrade` hooks via pacman to register the custom CGOS pacman repository.

## The `cg` command

`cg-aliases.sh` defines a single `cg()` shell function — a branded pacman wrapper. Subcommands map to pacman flags (e.g. `cg install pkg` → `pacman -S --needed pkg`). Unknown subcommands fall through to `sudo pacman` directly.
