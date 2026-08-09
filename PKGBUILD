# Maintainer: canadiangamer
pkgname=cgos-defaults
pkgver=1.0
pkgrel=1
pkgdesc="CGOS base defaults: shell config, aliases, and branding"
arch=('any')
url="https://gitlab.com/canadiangamerOS/cgos-defualts"
license=('MIT')
depends=('fastfetch-cgos' 'cgos-keyring')
optdepends=('zsh: zsh shell support' 'bash: bash shell support')
install=cgos-defaults.install

source=(
    'zshrc'
    'zprofile'
    'bashrc'
    'bash_profile'
    'cg-aliases.sh'
)
sha256sums=('SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP')

package() {
    # Shell config (skel — applies to new users)
    install -Dm644 zshrc         "$pkgdir/etc/skel/.zshrc"
    install -Dm644 zshrc         "$pkgdir/root/.zshrc"
    install -Dm644 zprofile      "$pkgdir/etc/skel/.zprofile"
    install -Dm644 zprofile      "$pkgdir/root/.zprofile"
    install -Dm644 bashrc        "$pkgdir/root/.bashrc"
    install -Dm644 bash_profile  "$pkgdir/root/.bash_profile"

    # /etc/skel/.bashrc and /etc/skel/.bash_profile are owned by the 'bash'
    # package, so we can't install directly over them (pacman file conflict).
    # Ship them here instead; cgos-defaults.install copies them into skel.
    install -Dm644 bashrc        "$pkgdir/usr/share/cgos-defaults/bashrc"
    install -Dm644 bash_profile  "$pkgdir/usr/share/cgos-defaults/bash_profile"

    # pacman wrapper alias
    install -Dm644 cg-aliases.sh "$pkgdir/etc/profile.d/cg-aliases.sh"
}
