# cg - Branded pacman wrapper with subcommands (like cg install, cg update, etc.)
cg() {
    if [[ $# -eq 0 ]]; then
        # No args → default to full update
        sudo pacman -Syu
        return
    fi

    local subcmd="$1"
    shift  # Remove the subcommand so "$@" has the remaining args (packages, etc.)

    case "$subcmd" in
        update|upgrade|sync)
            sudo pacman -Syu "$@"
            ;;
        install|add|in)
            sudo pacman -S --needed "$@"
            ;;
        search|find)
            pacman -Ss "$@"
            ;;
        info|show)
            pacman -Si "$@"
            ;;
        remove|rm|uninstall)
            sudo pacman -Rns "$@"
            ;;
        clean|autoclean)
            sudo pacman -Scc   # Or -Sc for milder clean
            ;;
        orphans)
            if [[ -n "$1" ]]; then
                # If args given, assume it's to remove them
                sudo pacman -Rns "$@"
            else
                pacman -Qdt   # Just list orphans
            fi
            ;;
        list|explicit)
            pacman -Qe "$@"
            ;;
        deps)
            pacman -Qdt "$@"
            ;;
        help|aliases)
            echo "cg subcommands:"
            echo "  cg               → sudo pacman -Syu"
            echo "  cg install PKG   → sudo pacman -S --needed PKG"
            echo "  cg update        → sudo pacman -Syu"
            echo "  cg search TERM   → pacman -Ss TERM"
            echo "  cg remove PKG    → sudo pacman -Rns PKG"
            echo "  cg clean         → sudo pacman -Scc"
            echo "  cg orphans       → list orphan packages"
            ;;
        *)
            # Fallback: pass directly to pacman (e.g. cg -Qi vim)
            sudo pacman "$subcmd" "$@"
            ;;
    esac
}
