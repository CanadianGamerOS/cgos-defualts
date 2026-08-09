# cgos-defaults

Base shell configuration and branding for **CanadianGamer OS (CGOS)**, an Arch Linux derivative. This package is what gives a fresh CGOS install its shell identity — prompt, colors, and the `cg` pacman wrapper — for both new users (via `/etc/skel`) and root.

## What it installs

| File | Installed to | Purpose |
|------|--------------|---------|
| `zshrc` | `/etc/skel/.zshrc`, `/root/.zshrc` | zsh prompt + `LS_COLORS` |
| `zprofile` | `/etc/skel/.zprofile`, `/root/.zprofile` | sources the aliases profile |
| `bashrc` | `/root/.bashrc` directly; `/etc/skel/.bashrc` via `.install` | bash prompt + `LS_COLORS` (mirrors zsh) |
| `bash_profile` | `/root/.bash_profile` directly; `/etc/skel/.bash_profile` via `.install` | sources the aliases profile |
| `cg-aliases.sh` | `/etc/profile.d/cg-aliases.sh` | the `cg` pacman wrapper function |

`cgos-defaults.install` copies the bash files into `/etc/skel/` since those paths are owned by the `bash` package and can't be claimed directly through pacman's file list. Trusting the CGOS signing key and adding the `[cgos]` repo block to `/etc/pacman.conf` is handled by the `cgos-keyring` dependency instead — see that package for bootstrap instructions.

## The `cg` command

`cg` is a branded, friendlier front-end for pacman. It maps short subcommands to pacman flags, and anything it doesn't recognize falls straight through to `sudo pacman`.

```sh
cg                 # sudo pacman -Syu
cg install PKG     # sudo pacman -S --needed PKG
cg search TERM     # pacman -Ss TERM
cg remove PKG      # sudo pacman -Rns PKG
cg clean           # sudo pacman -Scc
cg orphans         # list orphan packages
cg help            # list all subcommands
```

See `cg-aliases.sh` for the full subcommand table.

## Building

```sh
makepkg -si                          # build and install locally
makepkg --printsrcinfo > .SRCINFO    # regenerate .SRCINFO before publishing
```

After changing any source file, update `sha256sums` in `PKGBUILD`, or leave them as `'SKIP'` for local dev.

## Roadmap / ideas for expansion

This started as a handful of dotfiles and one shell function. Some directions worth exploring as CGOS grows:

- **Promote `cg` from a shell function to a real CLI.** A compiled binary (Go/Rust) or a standalone script (Python) would work identically in scripts and non-interactive shells, be testable in isolation, and open the door to subcommands that need real logic (arg parsing, JSON output, etc.) rather than a pacman flag mapping.
- **Config file support** (`~/.config/cgos/cg.conf` or similar) — default flags, preferred AUR helper, confirmation prompts on/off.
- **AUR helper integration** — `cg install` could fall back to `yay`/`paru` for AUR packages instead of only wrapping `pacman`.
- **Shell completion** — zsh/bash completion for `cg` subcommands and package names.
- **`cg update` niceties** — changelog summary, mirror health check, or a `--dry-run` that shows what would change.
- **Cross-shell parity tests** — a small script that diffs the zsh and bash configs to catch drift, since they're maintained as mirrors of each other today.
- **Package the CLI separately** from the dotfiles (`cgos-cli` vs `cgos-defaults`) once `cg` outgrows "a function shipped in `/etc/profile.d`."

None of this is committed to — just a starting list for whoever picks up the next piece.
