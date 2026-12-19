#!/bin/bash
# Instala o app num iPhone com jailbreak (iOS 6) via SSH, direto em /Applications.
# Uso: ./install_jb.sh IP_DO_IPHONE      (Cydia: instale "OpenSSH"; troque a senha 'alpine' do root!)
# Requer: ldid no Mac (brew install ldid) e ./build_ipa.sh ja executado.
set -euo pipefail
IP="${1:?uso: $0 IP_DO_IPHONE}"; cd "$(dirname "$0")"
APP=build/Payload/Tivizen.app
command -v ldid >/dev/null || { echo "Instale o ldid: brew install ldid"; exit 1; }
ldid -S "$APP/Tivizen"
ssh "root@$IP" 'rm -rf /Applications/Tivizen.app'
scp -r "$APP" "root@$IP:/Applications/Tivizen.app"
ssh "root@$IP" 'chown -R root:wheel /Applications/Tivizen.app && chmod -R 755 /Applications/Tivizen.app && su mobile -c uicache'
echo "Pronto. Se o icone nao aparecer, de um respring (ou reinicie o iPhone)."
