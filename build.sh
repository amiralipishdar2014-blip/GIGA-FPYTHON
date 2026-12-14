#!/data/data/com.termux/files/usr/bin/bash
set -e

PREFIX="/data/data/com.termux/files/usr"
ROOT="$HOME/GIGA-FPYTHON"
PKG="$ROOT/build/fpython"
REPO="$ROOT/repository"

test -f "$PREFIX/bin/fpython" || {
    echo "ERROR: fpython not found"
    exit 1
}

rm -rf "$PKG"
mkdir -p "$PKG/DEBIAN"
mkdir -p "$PKG/data/data/com.termux/files/usr/bin"
chmod 755 "$PKG" "$PKG/DEBIAN"

cp "$PREFIX/bin/fpython" "$PKG/data/data/com.termux/files/usr/bin/fpython"
chmod 755 "$PKG/data" "$PKG/data/data" "$PKG/data/data/com.termux" "$PKG/data/data/com.termux/files" "$PKG/data/data/com.termux/files/usr" "$PKG/data/data/com.termux/files/usr/bin" "$PKG/data/data/com.termux/files/usr/bin/fpython"

cat > "$PKG/DEBIAN/control" <<'CONTROL'
Package: fpython
Version: 3.0
Architecture: all
Maintainer: GIGA Team
Depends: python
Section: interpreters
Priority: optional
Description: GIGA Persian Python programming language
 Persian programming interface for Python on Termux.
CONTROL

chmod 644 "$PKG/DEBIAN/control"
mkdir -p "$REPO"

dpkg-deb --build "$PKG" "$REPO/fpython_3.0_all.deb"
echo "Package built successfully."
