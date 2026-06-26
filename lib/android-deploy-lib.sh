#!/usr/bin/env bash

# ----------------------------------------------------------------------------
# android-deploy-lib.sh
# Funções comuns para provisionamento Android via ADB + Makefile
# ----------------------------------------------------------------------------

set -Eeuo pipefail

MAKEFILE="${MAKEFILE:-Makefile}"
PUBKEY="${PUBKEY:-id_rsa_celular.pub}"
SSH_HOST="${SSH_HOST:-celular}"
SSH_PASS="${SSH_PASS:-carioca90}"
KNOWN_HOSTS="${KNOWN_HOSTS:-$HOME/.ssh/known_hosts}"

ANDROID_USER="${ANDROID_USER:-android}"
ANDROID_GROUP="${ANDROID_GROUP:-android}"
ANDROID_HOME="${ANDROID_HOME:-/home/android}"

RED='\033[0;31m'
GRN='\033[0;32m'
YLW='\033[0;33m'
BLU='\033[0;34m'
CYN='\033[0;36m'
BLD='\033[1m'
RST='\033[0m'

STEP=0
TOTAL="${TOTAL:-11}"

log_step() {
    STEP=$((STEP + 1))
    printf "\n${BLD}${BLU}[%s/%s]${RST} ${BLD}%s${RST}\n" "$STEP" "$TOTAL" "$1"
}

log_ok() { printf "  ${GRN}✓${RST} %s\n" "$1"; }
log_info() { printf "  ${CYN}→${RST} %s\n" "$1"; }
log_warn() { printf "  ${YLW}!${RST} %s\n" "$1"; }
log_err() { printf "  ${RED}✗${RST} %s\n" "$1"; }

die() {
    log_err "$1"
    exit 1
}

on_error() {
    local line="$1"
    local cmd="$2"

    printf "\n${RED}${BLD}erro inesperado${RST}\n"
    log_err "linha $line → $cmd"
    printf "  dica: verifique se o dispositivo está conectado: adb devices\n"
    printf "  dica: verifique se o Makefile possui o target correto\n"
    exit 1
}

enable_error_trap() {
    trap 'on_error "$LINENO" "$BASH_COMMAND"' ERR
}

require_file() {
    [[ -f "$1" ]] || die "arquivo obrigatório não encontrado: $1"
}

require_cmd() {
    command -v "$1" >/dev/null 2>&1 || die "comando não encontrado: $1"
}

check_requirements() {
    log_info "verificando pré-requisitos ..."

    require_file "$MAKEFILE"
    require_file "$PUBKEY"

    for cmd in make ssh ssh-keygen sshpass grep awk cut; do
        require_cmd "$cmd"
    done

    log_ok "pré-requisitos OK"
    printf "  ${CYN}host${RST}     : %s\n" "$SSH_HOST"
    printf "  ${CYN}pubkey${RST}   : %s\n" "$PUBKEY"
    printf "  ${CYN}makefile${RST} : %s\n\n" "$MAKEFILE"
}

target_exists() {
    grep -Eq "^[[:space:]]*$1[[:space:]]*:" "$MAKEFILE"
}

run_make() {
    local target="$1"

    target_exists "$target" || die "target '$target' não existe em $MAKEFILE"

    log_info "make $target"
    make -f "$MAKEFILE" "$target"
}

sleep_small() {
    sleep "${1:-1}"
}

tap_from_ui() {
    local pattern="$1"
    local label="$2"

    [[ -f ui.log ]] || die "ui.log não encontrado — rode 'make ui-info' antes"

    local cmd
    cmd="$(
        ./processa-taps.sh <ui.log |
            grep -E "$pattern" |
            head -n 1 |
            cut -d: -f2-
    )"

    [[ -n "$cmd" ]] || die "elemento '$label' não encontrado na UI"

    log_info "toque → $cmd"
    sh -c "$cmd"
}

ssh_run() {
    sshpass -p "$SSH_PASS" \
        ssh -o StrictHostKeyChecking=accept-new "$SSH_HOST" "$@"
}

ssh_sudo_run() {
    sshpass -p "$SSH_PASS" \
        ssh -o StrictHostKeyChecking=accept-new "$SSH_HOST" \
        "sudo sh -c '$*'"
}

install_ssh_public_key() {
    log_info "instalando chave pública SSH em $SSH_HOST"

    sshpass -p "$SSH_PASS" \
        ssh -o StrictHostKeyChecking=accept-new "$SSH_HOST" "
            sudo mkdir -p '$ANDROID_HOME/.ssh' &&
            sudo chmod 700 '$ANDROID_HOME/.ssh' &&
            sudo tee -a '$ANDROID_HOME/.ssh/authorized_keys' >/dev/null &&
            sudo chmod 600 '$ANDROID_HOME/.ssh/authorized_keys' &&
            sudo chown -R '$ANDROID_USER:$ANDROID_GROUP' '$ANDROID_HOME/.ssh'
        " <"$PUBKEY"

    log_ok "chave pública instalada"
}
