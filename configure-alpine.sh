#!/usr/bin/env bash

set -e

echo "[1/5] Ligando tela..."
make onoff-screen

sleep 1

echo "[2/5] Deslizando..."
make swipe-up

sleep 1

echo "[3/5] Desbloqueando..."
make unlock

sleep 1

echo "[4/5] Instalando Linux Deploy..."
make install-linux-deploy

sleep 1
echo "[4/5] arasta atela para ver onde está o programa instalafo ..."
make swipe-go-home

sleep 1
echo pega informacao da tela
make ui-info

sleep 2
echo "abre aplicacao"
./processa-taps.sh <ui.log | grep 'Linux Deploy' | cut -d: -f2 | sh

sleep 1
echo pega informacao da tela
make ui-info

echo "permire root[OK]"
sleep 2
./processa-taps.sh <ui.log | grep -E 'Permitir[ ]*:' | cut -d: -f2 | sh

sleep 2
echo sobe arquivos de configuracao:
make configure

sleep 2
echo monsta linux
make montando

sleep 2
echo start
make start

sleep 2
echo status
make status

sleep 2
echo openssh
make openssh

sleep 2
echo sshkeygen
make sshkeygen

sleep 2
echo passwd
make passwd

sleep 2
echo stop
make stop

sleep 2
echo start
make start

sleep 2
# sshpass -p faa79e08 \
#     ssh celular \
#     "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys" \
#     <id_rsa_celular.pub

# ssh celular

#ssh-keygen -f '/home/ivan/.ssh/known_hosts' -R 'celular'
echo "[OK] Deploy concluído."
exit 0

#make desmontando uninstall-linux-deploy home onoff-screen
