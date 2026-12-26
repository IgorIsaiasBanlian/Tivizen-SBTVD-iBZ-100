#!/bin/bash
# Roda os testes do nucleo com detectores de erro de memoria (gcc ou clang; Linux ou macOS).
set -e; cd "$(dirname "$0")/.."; T="${TMPDIR:-/tmp}/tvz_tests"; rm -rf "$T"; mkdir -p "$T"
CORE="Core/dongle.c Core/latm.c Core/psi.c Core/sim_dongle.c Core/sms.c Core/ts_hls.c Core/tvnb.c Core/hls_server.c"
F="-std=gnu99 -Wall -Wextra -g -O1 -fsanitize=address,undefined -fno-sanitize-recover=undefined"
${CC:-cc} $F -o "$T/core" tests/test_core.c $CORE -lpthread
"$T/core" Resources/isdbt_rio.inp Resources/demo.ts "$T"
