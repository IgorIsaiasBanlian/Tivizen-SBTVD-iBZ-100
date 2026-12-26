#!/bin/bash
# Instala dist/Tivizen.deb no iPhone com jailbreak, pela rede. Uso: ./instalar.sh IP_DO_IPHONE
# No Cydia, instale antes o OpenSSH. Senha inicial do root: alpine (troque com o comando passwd).
set -euo pipefail
IP="${1:?uso: $0 IP_DO_IPHONE}"; cd "$(dirname "$0")"; . tools/ssh_iphone.sh
iphone "$IP" 'cat > /tmp/tivizen.deb && dpkg -i /tmp/tivizen.deb; r=$?; rm -f /tmp/tivizen.deb; killall Tivizen 2>/dev/null; exit $r' < dist/Tivizen.deb
echo "Pronto. Se o icone nao aparecer, reinicie o iPhone."
