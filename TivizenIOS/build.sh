#!/bin/bash
# Compila o app para iPhone 4S (armv7, iOS 6.0+) e gera dist/Tivizen.ipa e dist/Tivizen.deb.
#
#  Linux : rode antes tools/preparar_linux.sh (monta linker, SDK e ldid em ./toolchain).
#  macOS : precisa do Xcode 15.4 ou anterior (os seguintes nao geram armv7) e do ldid (brew install ldid).
#          O SDK 9.3 do projeto Theos e baixado sozinho, porque o do Xcode nao serve para o iOS 6.
#
# Variaveis opcionais: SDK=/caminho/iPhoneOS9.3.sdk  TOOLCHAIN=/pasta/com/ld/e/ldid
set -euo pipefail
cd "$(dirname "$0")"
MIN=6.0; TOOLCHAIN="${TOOLCHAIN:-$PWD/toolchain/bin}"; SDK="${SDK:-$PWD/toolchain/sdks/iPhoneOS9.3.sdk}"
[ -d "$SDK" ] || bash tools/baixar_sdk.sh "$SDK"
[ -f "$SDK/dinamicos.txt" ] || python3 tools/ajustar_sdk.py "$SDK"
SDK="$(cd "$SDK" && pwd)"                       # o linker precisa do caminho completo
if [ "$(uname)" = Darwin ]; then
  CC="$(xcrun -find clang)"; LDID="$(command -v ldid || true)"
  LINK=("$CC" -target armv7-apple-ios$MIN -isysroot "$SDK")
  # do Xcode 15 em diante o linker novo nao conhece armv7; o antigo vem junto
  "$CC" --version | grep -qE "clang-(1[5-9]|[2-9][0-9])" && LINK+=(-Wl,-ld_classic)
  DEAD=(-Wl,-dead_strip -Wl,-x)
else
  CC="${CC:-clang}"; LDID="$TOOLCHAIN/ldid"; [ -x "$TOOLCHAIN/ld" ] || { echo "Rode antes: bash tools/preparar_linux.sh"; exit 1; }
  LINK=("$TOOLCHAIN/ld" -arch armv7 -iphoneos_version_min $MIN -syslibroot "$SDK"); DEAD=(-dead_strip -x -lSystem)
fi
[ -x "$LDID" ] || { echo "Falta o ldid (macOS: brew install ldid)"; exit 1; }
DIN=()     # classes que mudaram de biblioteca depois do iOS 6
while read -r n; do if [ "$(uname)" = Darwin ]; then DIN+=(-Xlinker -U -Xlinker "$n"); else DIN+=(-U "$n"); fi; done < "$SDK/dinamicos.txt"
rm -rf build && mkdir -p build/obj build/Tivizen.app dist
FLAGS=(-target armv7-apple-ios$MIN -isysroot "$SDK" -Os -g0 -D_FORTIFY_SOURCE=0 -std=gnu99 -Wall -Wextra -Wno-unused-parameter -ICore -ISources)
OBJ=()
for f in Core/*.c; do o="build/obj/$(basename "$f").o"; "$CC" "${FLAGS[@]}" -c "$f" -o "$o"; OBJ+=("$o"); done
for f in Sources/*.m; do o="build/obj/$(basename "$f").o"; "$CC" "${FLAGS[@]}" -fobjc-arc -Wunguarded-availability -Wno-deprecated-declarations -c "$f" -o "$o"; OBJ+=("$o"); done
FW=(); for f in Foundation UIKit CoreGraphics CoreFoundation ExternalAccessory MediaPlayer AVFoundation; do FW+=(-framework $f); done
"${LINK[@]}" "${OBJ[@]}" "${FW[@]}" -lobjc "${DEAD[@]}" "${DIN[@]}" -o build/Tivizen.app/Tivizen
cp Resources/* build/Tivizen.app/; printf 'APPL????' > build/Tivizen.app/PkgInfo
"$LDID" -Hsha1 -S build/Tivizen.app/Tivizen     # assinatura ad-hoc; SHA-1 e o que o iOS 6 entende
python3 tools/empacotar.py build/Tivizen.app dist
