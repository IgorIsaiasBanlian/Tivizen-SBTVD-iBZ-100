#!/bin/bash
# Executa a camada Objective-C no Linux com GNUstep (libobjc2 + libs-base). Uso: GS=/prefixo/do/gnustep tests/ios/run.sh
set -e; cd "$(dirname "$0")/../.."; GS="${GS:?defina GS}"; T="${TMPDIR:-/tmp}/tvz_ios"; rm -rf "$T"; mkdir -p "$T/home"
O=(); for f in Core/*.c; do gcc -g -O1 -std=gnu99 -ICore -c "$f" -o "$T/$(basename "$f").o"; O+=("$T/$(basename "$f").o"); done
for f in Sources/TVZReceiver.m Sources/TVZLog.m tests/ios/fakes.m tests/ios/test_receiver.m; do
  clang -g -O1 -fobjc-runtime=gnustep-2.0 -fblocks -fobjc-arc -fexceptions -fobjc-exceptions -std=gnu99 -D_GNU_SOURCE -DGNUSTEP -DGNUSTEP_BASE_LIBRARY=1 -D_NATIVE_OBJC_EXCEPTIONS -DGNU_RUNTIME=1 \
    -include tests/ios/shim.h -Itests/ios -ICore -ISources -I"$GS/include" -Wno-nullability-completeness -c "$f" -o "$T/$(basename "$f").o"; O+=("$T/$(basename "$f").o"); done
clang -o "$T/teste" "${O[@]}" -L"$GS/lib" -Wl,-rpath,"$GS/lib" -lgnustep-base -lobjc -lpthread -lm
mkdir -p "$T/teste.app/Resources"; mv "$T/teste" "$T/teste.app/"; cp Resources/isdbt_rio.inp Resources/demo.ts "$T/teste.app/Resources/"
HOME="$T/home" LD_LIBRARY_PATH="$GS/lib" "$T/teste.app/teste"
