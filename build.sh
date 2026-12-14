#!/data/data/com.termux/files/usr/bin/bash
set -e

PREFIX="/data/data/com.termux/files/usr"
ROOT="$HOME/GIGA-FPYTHON"
PKG="$ROOT/build/fpython"
REPO="$ROOT/repository"

if [ ! -f "$PREFIX/bin/fpython" ]; then
    echo "ERROR: fpython is not installed."
    exit 1
fi

rm -rf "$PKG"
mkdir -p "$PKG/DEBIAN"
mkdir -p "$PKG/data/data/com.termux/files/usr/bin"

cp "$PREFIX/bin/fpython" \
"$PKG/data/data/com.termux/files/usr/bin/fpython"

chmod 755 "$PKG/data/data/com.termux/files/usr/bin/fpython"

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

mkdir -p "$REPO"

dpkg-deb --build "$PKG" "$REPO/fpython_3.0_all.deb"

echo "Package built successfully."
