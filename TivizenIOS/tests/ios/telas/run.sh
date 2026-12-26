#!/bin/bash
# Executa a interface do app no Linux e grava uma imagem de cada tela. Uso: GS=/prefixo/do/gnustep tests/ios/telas/run.sh [pasta]
# Precisa de: GNUstep com libobjc2, libpango1.0-dev, fonts-urw-base35 e ffmpeg.
set -e; cd "$(dirname "$0")/../../.."; GS="${GS:?defina GS}"; T="${TMPDIR:-/tmp}/tvz_telas"; OUT="${1:-$T/png}"; rm -rf "$T"; mkdir -p "$T/telas.app/Resources" "$OUT"; O=()
PC="$(pkg-config --cflags pangocairo)"
for f in Core/*.c; do gcc -O1 -std=gnu99 -ICore -c "$f" -o "$T/$(basename "$f").o"; O+=("$T/$(basename "$f").o"); done
for f in Sources/TVZReceiver.m Sources/TVZLog.m Sources/TVZInspector.m Sources/TVZMainViewController.m Sources/TVZTextViewController.m tests/ios/fakes.m tests/ios/telas/uikit.m tests/ios/telas/telas.m; do
  clang -g -O1 -fobjc-runtime=gnustep-2.0 -fblocks -fobjc-arc -fexceptions -fobjc-exceptions -std=gnu99 -D_GNU_SOURCE -DGNUSTEP -DGNUSTEP_BASE_LIBRARY=1 -D_NATIVE_OBJC_EXCEPTIONS -DGNU_RUNTIME=1 \
    -include tests/ios/shim.h -Itests/ios/telas -Itests/ios -ICore -ISources -I"$GS/include" $PC -Wno-deprecated-declarations -Wno-nullability-completeness -c "$f" -o "$T/$(basename "$f").o"; O+=("$T/$(basename "$f").o"); done
clang -o "$T/telas.app/telas" "${O[@]}" -L"$GS/lib" -Wl,-rpath,"$GS/lib" -lgnustep-base -lobjc -lpthread -lm $(pkg-config --libs pangocairo)
cp Resources/isdbt_rio.inp Resources/demo.ts Resources/Info.plist "$T/telas.app/Resources/"
LD_LIBRARY_PATH="$GS/lib" "$T/telas.app/telas" "$OUT"
