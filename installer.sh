#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [[ -f "$SCRIPT_DIR/installer.conf" ]]; then
    # shellcheck disable=SC1091
    source "$SCRIPT_DIR/installer.conf"
fi

# shellcheck disable=SC1091
source "$SCRIPT_DIR/lib/android-deploy-lib.sh"

enable_error_trap

TOTAL=5

install_linux_deploy_app() {
    log_step "Ligando tela"
    run_make onoff-screen
    log_ok "tela ligada"
    sleep_small 1

    log_step "Desbloqueando dispositivo"
    run_make swipe-up
    sleep_small 1
    run_make unlock
    log_ok "dispositivo desbloqueado"
    sleep_small 1

    log_step "Instalando Linux Deploy"
    run_make install-linux-deploy
    log_ok "Linux Deploy instalado"
    sleep_small 1
}

open_linux_deploy() {
    log_step "Abrindo Linux Deploy"

    run_make swipe-go-home
    sleep_small 1

    log_info "capturando layout da UI"
    run_make ui-info
    sleep_small 2

    log_info "localizando ícone Linux Deploy"
    tap_from_ui 'Linux Deploy' 'Linux Deploy'

    log_ok "Linux Deploy aberto"
    sleep_small 1
}

grant_root_permission() {
    log_step "Concedendo permissão root ao Linux Deploy"

    run_make ui-info
    sleep_small 2

    log_info "localizando botão Permitir"
    tap_from_ui 'Permitir[ ]*:' 'Permitir'

    log_ok "permissão root concedida"
    sleep_small 2
}

main() {
    case "${1:-install}" in
        check)
            check_requirements
            ;;

        install-app)
            check_requirements
            install_linux_deploy_app
            ;;

        open-app)
            check_requirements
            open_linux_deploy
            ;;

        grant-root)
            check_requirements
            grant_root_permission
            ;;

        install-ssh-key)
            check_requirements
            install_ssh_public_key
            ;;

        install)
            check_requirements
            install_linux_deploy_app
            open_linux_deploy
            grant_root_permission
            ;;

        *)
            echo "Uso:"
            echo "  $0 install"
            echo "  $0 check"
            echo "  $0 install-app"
            echo "  $0 open-app"
            echo "  $0 grant-root"
            echo "  $0 install-ssh-key"
            exit 1
            ;;
    esac
}

main "$@"
