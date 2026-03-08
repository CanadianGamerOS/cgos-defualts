# Maintainer: canadiangamer
pkgname=cgos-defaults
pkgver=1.0
pkgrel=1
pkgdesc="CGOS base defaults: shell config, aliases, and branding"
arch=('any')
url="https://gitlab.com/canadiangamerOS/cgos-defualts"
license=('MIT')
depends=('zsh' 'fastfetch-cgos')

source=(
    'zshrc'
    'zprofile'
    'cg-aliases.sh'
    'os-release'
    'fastfetch.jsonc'
)
sha256sums=('SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP')

package() {
    # Shell config (skel — applies to new users)
    install -Dm644 zshrc         "$pkgdir/etc/skel/.zshrc"
    install -Dm644 zshrc         "$pkgdir/root/.zshrc"
    install -Dm644 zprofile      "$pkgdir/etc/skel/.zprofile"
    install -Dm644 zprofile      "$pkgdir/root/.zprofile"

    # pacman wrapper alias
    install -Dm644 cg-aliases.sh "$pkgdir/etc/profile.d/cg-aliases.sh"

    # Distro branding
    install -Dm644 os-release    "$pkgdir/usr/lib/os-release"

    # fastfetch config (system-wide default)
    install -Dm644 fastfetch.jsonc "$pkgdir/etc/fastfetch/config.jsonc"
}
