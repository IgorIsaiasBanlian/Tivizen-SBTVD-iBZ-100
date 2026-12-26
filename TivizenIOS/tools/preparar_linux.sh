#!/bin/bash
# Monta em ./toolchain tudo o que o build.sh precisa no Linux (testado no Ubuntu 24.04).
# Antes: sudo apt install clang git make autoconf automake libtool libssl-dev libplist-dev pkg-config python3
set -euo pipefail
cd "$(dirname "$0")/.."; mkdir -p toolchain/bin toolchain/src; R="$PWD/toolchain"
[ -d "$R/sdks/iPhoneOS9.3.sdk" ] || bash tools/baixar_sdk.sh "$R/sdks/iPhoneOS9.3.sdk"
if [ ! -x "$R/bin/ld" ]; then              # ld64-264.3: a ultima versao que le .tbd sem a libtapi
  git clone -q --depth 1 -b 886-ld64-264.3 https://github.com/tpoechtrager/cctools-port "$R/src/cctools-port"; cd "$R/src/cctools-port/cctools"
  ./configure --target=arm-apple-darwin11 --disable-lto-support CC=clang CXX=clang++ \
    CFLAGS="-O1 -w -Wno-implicit-function-declaration -Wno-int-conversion -Wno-incompatible-function-pointer-types -Wno-implicit-int -fcommon" \
    CXXFLAGS="-O1 -w -std=gnu++14 -include cstdint -include cstring -include climits -Wno-c++11-narrowing -Wno-reserved-user-defined-literal" >/dev/null
  make -k -j"$(nproc)" >/dev/null 2>&1 || true; cp ld64/src/ld/ld "$R/bin/ld"
fi
if [ ! -x "$R/bin/ldid" ]; then git clone -q --depth 1 https://github.com/ProcursusTeam/ldid "$R/src/ldid"; make -C "$R/src/ldid" >/dev/null 2>&1; cp "$R/src/ldid/ldid" "$R/bin/ldid"; fi
echo "Pronto: $R/bin"; ls "$R/bin"
