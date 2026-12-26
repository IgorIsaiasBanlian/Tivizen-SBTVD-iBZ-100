# Uso interno: define a funcao iphone IP comando...
# O OpenSSH do Cydia e antigo; o macOS atual recusa os algoritmos dele se nao forem pedidos de forma explicita.
iphone() { local ip="$1"; shift; ssh -oHostKeyAlgorithms=+ssh-rsa -oPubkeyAcceptedAlgorithms=+ssh-rsa -oKexAlgorithms=+diffie-hellman-group14-sha1,diffie-hellman-group1-sha1 \
  -oCiphers=+aes128-cbc,3des-cbc -oMACs=+hmac-sha1 -oConnectTimeout=10 "root@$ip" "$@"; }
