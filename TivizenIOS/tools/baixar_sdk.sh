#!/bin/bash
# Baixa so o iPhoneOS9.3.sdk do repositorio do Theos. Uso: baixar_sdk.sh destino/iPhoneOS9.3.sdk
set -euo pipefail
D="$1"; T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
git clone -q --depth 1 --filter=blob:none --sparse https://github.com/theos/sdks "$T/s"
git -C "$T/s" sparse-checkout set --no-cone '/iPhoneOS9.3.sdk/'
mkdir -p "$(dirname "$D")"; mv "$T/s/iPhoneOS9.3.sdk" "$D"
# este SDK reduzido cita a liblaunch sem inclui-la e omite funcoes basicas da libSystem;
# declaradas aqui, o linker as liga a /usr/lib/libSystem.B.dylib, onde existem desde o primeiro iOS
[ -e "$D/usr/lib/system/liblaunch.tbd" ] || cat > "$D/usr/lib/system/liblaunch.tbd" <<'TBD'
---
archs:                 [ armv7, armv7s, arm64, i386, x86_64 ]
platform:              ios
install-name:          /usr/lib/system/liblaunch.dylib
current-version:       1
compatibility-version: 1
exports:
  - archs:              [ armv7, armv7s, arm64, i386, x86_64 ]
    symbols:            [ _launch_msg, _memcpy, _memmove, _memset, _memcmp, _memchr, _strcmp, _strncmp, _strchr, _strlen, _strstr, _bzero ]
...
TBD
python3 "$(dirname "$0")/ajustar_sdk.py" "$D"; echo "SDK em $D"
