#!/usr/bin/env bash
set -euo pipefail

VERSION="${VERSION:-25.12.2}"
EASYTIER_VERSION="${EASYTIER_VERSION:-v2.6.4}"
PROFILE="d-team_newifi-d2"
TARGET="ramips/mt7621"
ROOT="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$ROOT/work}"

IB_NAME="immortalwrt-imagebuilder-${VERSION}-${TARGET/\//-}.Linux-x86_64"
IB_URL="https://downloads.immortalwrt.org/releases/${VERSION}/targets/${TARGET}/${IB_NAME}.tar.zst"
ET_ZIP="EasyTier-${EASYTIER_VERSION}-mipsel_24kc-SNAPSHOT.zip"
ET_URL="https://github.com/EasyTier/luci-app-easytier/releases/download/${EASYTIER_VERSION}/${ET_ZIP}"

mkdir -p "$WORK"
cd "$WORK"
[ -f "${IB_NAME}.tar.zst" ] || curl -fL --retry 3 -o "${IB_NAME}.tar.zst" "$IB_URL"
[ -d "$IB_NAME" ] || tar --zstd -xf "${IB_NAME}.tar.zst"
[ -f "$ET_ZIP" ] || curl -fL --retry 3 -o "$ET_ZIP" "$ET_URL"

rm -rf et && unzip -q "$ET_ZIP" -d et
mkdir -p "$IB_NAME/packages"
cp et/easytier-noweb-*.apk et/luci-app-easytier-*.apk et/luci-i18n-easytier-zh-cn-*.apk "$IB_NAME/packages/"

PACKAGES="$(grep -vE '^\s*(#|$)' "$ROOT/packages.txt" | tr '\n' ' ')"

cd "$IB_NAME"
make image PROFILE="$PROFILE" PACKAGES="$PACKAGES" FILES="$ROOT/files" ROOTFS_PARTSIZE=

mkdir -p "$ROOT/out"
cp bin/targets/${TARGET}/*${PROFILE}*sysupgrade.bin bin/targets/${TARGET}/*${PROFILE}*.manifest "$ROOT/out/"
(cd "$ROOT/out" && sha256sum *.bin > sha256sums)
ls -la "$ROOT/out"
