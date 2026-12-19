#!/bin/bash
# Compila o app para iPhone 4S (armv7) e empacota Tivizen.ipa SEM assinatura.
# Requer macOS + Xcode (ferramentas de linha de comando). Para o 4S use um Xcode que ainda
# compile armv7 (Xcode 9.x ou anterior) -- ver README.
set -euo pipefail
cd "$(dirname "$0")"
MIN_IOS="${MIN_IOS:-6.0}"          # iPhone 4S com iOS 6.1.3. (ARC exige >=5.0 neste codigo)
SDK="${SDK:-iphoneos}"
OUT=build; APP="$OUT/Payload/Tivizen.app"
rm -rf "$OUT"; mkdir -p "$APP"
CC="$(xcrun -sdk $SDK -find clang)"; SYSROOT="${SYSROOT:-$(xcrun -sdk $SDK --show-sdk-path)}"   # SYSROOT=/caminho/iPhoneOS9.3.sdk para usar um SDK antigo
FLAGS=(-arch armv7 -isysroot "$SYSROOT" -miphoneos-version-min="$MIN_IOS" -fobjc-arc -O2 -Wall -ICore -ISources)
"$CC" "${FLAGS[@]}" -c Core/sms_proto.c -o "$OUT/sms_proto.o"
"$CC" "${FLAGS[@]}" -c Core/ts_hls.c    -o "$OUT/ts_hls.o"
OBJS=("$OUT/sms_proto.o" "$OUT/ts_hls.o")
for f in Sources/*.m; do o="$OUT/$(basename "${f%.m}").o"; "$CC" "${FLAGS[@]}" -c "$f" -o "$o"; OBJS+=("$o"); done
"$CC" -arch armv7 -isysroot "$SYSROOT" -miphoneos-version-min="$MIN_IOS" "${OBJS[@]}" \
  -framework Foundation -framework UIKit -framework CoreGraphics -framework ExternalAccessory \
  -framework MediaPlayer -framework AVFoundation -o "$APP/Tivizen"
cp Resources/Info.plist Resources/Icon.png "Resources/Icon@2x.png" Resources/isdbt_rio.inp "$APP/"
echo -n "APPL????" > "$APP/PkgInfo"
if command -v ldid >/dev/null; then ldid -S "$APP/Tivizen"; echo "(assinatura ad-hoc com ldid)"; fi
(cd "$OUT" && rm -f ../Tivizen.ipa && zip -qr ../Tivizen.ipa Payload)
echo "OK -> $(pwd)/Tivizen.ipa"
