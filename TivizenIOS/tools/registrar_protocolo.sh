#!/bin/bash
# Acrescenta uma string de protocolo MFi ao app ja instalado. Uso: tools/registrar_protocolo.sh IP com.fabricante.protocolo
set -euo pipefail
IP="${1:?uso: $0 IP protocolo}"; P="${2:?uso: $0 IP protocolo}"; cd "$(dirname "$0")/.."; . tools/ssh_iphone.sh; F=/Applications/Tivizen.app/Info.plist; T="$(mktemp)"; trap 'rm -f "$T"' EXIT
iphone "$IP" "cat $F" > "$T"
python3 - "$T" "$P" <<'PY'
import plistlib, sys
f, p = sys.argv[1:]; d = plistlib.load(open(f, "rb")); a = d.setdefault("UISupportedExternalAccessoryProtocols", [])
if p not in a: a.insert(0, p)
plistlib.dump(d, open(f, "wb"))
PY
iphone "$IP" "cat > $F && chown mobile:mobile $F && su mobile -c uicache; killall Tivizen 2>/dev/null; true" < "$T"; echo "Registrado: $P. Abra o app."
