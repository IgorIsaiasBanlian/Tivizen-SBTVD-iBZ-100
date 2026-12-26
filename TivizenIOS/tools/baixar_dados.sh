#!/bin/bash
# Traz do iPhone o log, a captura e as gravacoes. Uso: tools/baixar_dados.sh IP_DO_IPHONE   -> pasta dados_iphone/
set -euo pipefail
IP="${1:?uso: $0 IP_DO_IPHONE}"; cd "$(dirname "$0")/.."; . tools/ssh_iphone.sh; mkdir -p dados_iphone
iphone "$IP" 'cd /var/mobile/Documents && tar cf - Tivizen' | tar xf - -C dados_iphone; ls -la dados_iphone/Tivizen
