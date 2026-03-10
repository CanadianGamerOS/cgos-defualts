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
)
sha256sums=('SKIP' 'SKIP' 'SKIP')

package() {
    # Shell config (skel — applies to new users)
    install -Dm644 zshrc         "$pkgdir/etc/skel/.zshrc"
    install -Dm644 zshrc         "$pkgdir/root/.zshrc"
    install -Dm644 zprofile      "$pkgdir/etc/skel/.zprofile"
    install -Dm644 zprofile      "$pkgdir/root/.zprofile"

    # pacman wrapper alias
    install -Dm644 cg-aliases.sh "$pkgdir/etc/profile.d/cg-aliases.sh"
}

post_install() {
    if ! grep -q '^\[cgos\]' /etc/pacman.conf; then
        printf '\n[cgos]\nSigLevel = Never\nServer = https://cgos-repo.canadian-gamer.com/x86_64\nServer = https://cgos-repo-cd5cb0.gitlab.io/x86_64\n' >> /etc/pacman.conf
    fi
}

post_upgrade() {
    post_install
}
