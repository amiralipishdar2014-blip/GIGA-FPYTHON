#!/data/data/com.termux/files/usr/bin/bash
set -e

cd "$HOME/GIGA-FPYTHON/repository"

DEB="fpython_3.0_all.deb"

if [ ! -f "$DEB" ]; then
    echo "Package not found. Run ./build.sh first."
    exit 1
fi

SIZE=$(wc -c < "$DEB")
MD5=$(md5sum "$DEB" | awk '{print $1}')
SHA=$(sha256sum "$DEB" | awk '{print $1}')

cat > Packages <<PKG
Package: fpython
Version: 3.0
Architecture: all
Maintainer: GIGA Team
Depends: python
Section: interpreters
Priority: optional
Filename: $DEB
Size: $SIZE
MD5sum: $MD5
SHA256: $SHA
Description: GIGA Persian Python programming language
 Persian programming interface for Python on Termux.

PKG

gzip -9 -c Packages > Packages.gz

echo "APT repository metadata created."
