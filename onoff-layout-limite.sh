#!/usr/bin/env bash
set -euo pipefail

# Configurações
readonly GESTURE_COUNT="${1:-22}" # Número de gestos (padrão 22)
readonly GESTURE_DELAY=0.5        # Delay entre gestos (segundos)
readonly UI_LOG="ui.log"
readonly PROCESS_SCRIPT="./processa-taps.sh"

# Função para verificar se o dispositivo está conectado
check_device() {
    if ! adb devices | grep -q "device$"; then
        echo "Erro: Nenhum dispositivo Android conectado via ADB." >&2
        exit 1
    fi
}

# Função para verificar dependências
check_dependencies() {
    local deps=("adb" "make" "$PROCESS_SCRIPT")
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &>/dev/null && [[ "$dep" != "$PROCESS_SCRIPT" ]]; then
            echo "Erro: Dependência não encontrada: $dep" >&2
            exit 1
        fi
        if [[ "$dep" == "$PROCESS_SCRIPT" ]] && [[ ! -x "$dep" ]]; then
            echo "Erro: $PROCESS_SCRIPT não encontrado ou não executável." >&2
            exit 1
        fi
    done
}

# Função principal
main() {
    check_dependencies
    check_device

    # Ativar configurações de desenvolvedor (assumindo que o target existe)
    make developer-settings

    # Executar gestos de navegação (recent apps swipe down)
    for ((i = 1; i <= GESTURE_COUNT; i++)); do
        echo "Gestor $i de $GESTURE_COUNT"
        make gesture-recent-down
        sleep "$GESTURE_DELAY"
    done

    # Capturar informações da UI
    make ui-info

    # Se o arquivo de log foi gerado, processar e executar o comando para "Mostrar limites de layout"
    if [[ -f "$UI_LOG" ]]; then
        echo "Processando $UI_LOG para encontrar 'Mostrar limites de layout'..."
        # Extrai o comando de tap (após o ':' do grep)
        local tap_cmd
        tap_cmd="$("$PROCESS_SCRIPT" <"$UI_LOG" | grep 'Mostrar limites de layout' | cut -d: -f2 | sed 's/^[[:space:]]*//')"
        if [[ -n "$tap_cmd" ]]; then
            echo "Executando: $tap_cmd"
            eval "$tap_cmd"
        else
            echo "Aviso: 'Mostrar limites de layout' não encontrado em $UI_LOG." >&2
        fi
    else
        echo "Arquivo $UI_LOG não encontrado. Nenhum tap executado." >&2
    fi
}

# Executar apenas se o script for chamado diretamente
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi
