#!/usr/bin/env bash

set -Eeuo pipefail

cat >installer.conf <<'EOF'
MAKEFILE=Makefile
PUBKEY=id_rsa_celular.pub
SSH_HOST=celular
SSH_PASS=carioca90
KNOWN_HOSTS=$HOME/.ssh/known_hosts

ANDROID_USER=android
ANDROID_GROUP=android
ANDROID_HOME=/home/android
EOF

echo "installer.conf criado"
