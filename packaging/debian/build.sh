#!/bin/sh
set -eu
umask 022

PKG=calc-tkinter
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/../.." && pwd)

VERSION=$(sed -n 's/^Version:[[:space:]]*//p' "$HERE/DEBIAN/control")
ARCH=$(sed -n 's/^Architecture:[[:space:]]*//p' "$HERE/DEBIAN/control")
OUT="$HERE/${PKG}_${VERSION}_${ARCH}.deb"

if ! command -v dpkg-deb >/dev/null 2>&1; then
    echo "dpkg-deb не найден. Установите пакет dpkg (Debian/Ubuntu)." >&2
    exit 1
fi

STAGE=$(mktemp -d "${TMPDIR:-/tmp}/${PKG}.XXXXXX")
trap 'rm -rf "$STAGE"' EXIT INT TERM
chmod 755 "$STAGE"

# Приложение берётся из корня репозитория и здесь не дублируется.
install -Dm644 "$ROOT/main.py" "$STAGE/usr/share/$PKG/main.py"
install -Dm644 "$ROOT/operations.py" "$STAGE/usr/share/$PKG/operations.py"

install -Dm755 "$HERE/calc-tkinter.sh" "$STAGE/usr/bin/$PKG"
install -Dm644 "$HERE/calc-tkinter.desktop" "$STAGE/usr/share/applications/$PKG.desktop"

install -Dm644 "$HERE/DEBIAN/control" "$STAGE/DEBIAN/control"
install -Dm755 "$HERE/DEBIAN/postinst" "$STAGE/DEBIAN/postinst"
install -Dm755 "$HERE/DEBIAN/postrm" "$STAGE/DEBIAN/postrm"

(cd "$STAGE" && find usr -type f | sort | xargs md5sum > DEBIAN/md5sums)

dpkg-deb --root-owner-group --build "$STAGE" "$OUT"

echo "Готово: $OUT"
