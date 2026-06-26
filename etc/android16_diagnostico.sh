#!/system/bin/sh
# Diagnóstico Android 16 / Android shell / Termux compatível com /system/bin/sh
# Gera relatório sem parar quando comandos não existem ou dão permissão negada.

OUT="android_diagnostico_$(date +%Y%m%d_%H%M%S 2>/dev/null).txt"
[ -z "$OUT" ] && OUT="android_diagnostico.txt"

line() { printf '%s\n' '============================================================' | tee -a "$OUT"; }
section() {
    printf '\n' | tee -a "$OUT"
    line
    printf '%s\n' "$1" | tee -a "$OUT"
    line
}
run() {
    printf '\n$ %s\n' "$*" | tee -a "$OUT"
    sh -c "$*" >>"$OUT" 2>&1
    rc=$?
    [ "$rc" -ne 0 ] && printf '[erro/sem permissão/indisponível: código %s]\n' "$rc" >>"$OUT"
}
exists() { command -v "$1" >/dev/null 2>&1; }
run_if() { if exists "$1"; then
    shift
    run "$*"
else printf '\n$ %s\n[comando não encontrado]\n' "$1" | tee -a "$OUT"; fi; }
readfile() {
    printf '\n$ cat %s\n' "$1" | tee -a "$OUT"
    if [ -r "$1" ]; then cat "$1" >>"$OUT" 2>&1; else printf '[arquivo não existe ou sem permissão]\n' >>"$OUT"; fi
}

# detecta interface principal sem assumir wlan0
IFACE=""
IFACE=$(ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="dev") {print $(i+1); exit}}')
[ -z "$IFACE" ] && [ -d /sys/class/net/wlan0 ] && IFACE="wlan0"
[ -z "$IFACE" ] && IFACE="desconhecida"

section "RESUMO"
printf 'Arquivo: %s\n' "$OUT" | tee -a "$OUT"
printf 'Data: %s\n' "$(date 2>/dev/null)" | tee -a "$OUT"
printf 'Interface principal detectada: %s\n' "$IFACE" | tee -a "$OUT"

section "TERMUX, SHELL E BINÁRIOS"
run 'echo SHELL=$SHELL'
run 'echo PATH=$PATH'
run 'id'
run 'pwd'
run 'uname -a'
run 'command -v sh; command -v ip; command -v awk; command -v cut; command -v dumpsys; command -v cmd; command -v settings; command -v pm; command -v getprop; command -v toybox; command -v toolbox; command -v busybox'
run 'toybox 2>/dev/null | head -50'
run 'busybox 2>/dev/null | head -20'
run 'pkg list-installed 2>/dev/null || true'

section "ANDROID / BUILD / PROPRIEDADES PRINCIPAIS"
run 'getprop ro.build.version.release'
run 'getprop ro.build.version.sdk'
run 'getprop ro.build.version.security_patch'
run 'getprop ro.product.manufacturer'
run 'getprop ro.product.brand'
run 'getprop ro.product.model'
run 'getprop ro.product.device'
run 'getprop ro.product.name'
run 'getprop ro.hardware'
run 'getprop ro.board.platform'
run 'getprop ro.bootloader'
run 'getprop ro.boot.verifiedbootstate'
run 'getprop ro.boot.flash.locked'
run 'getprop ro.debuggable'
run 'getprop ro.secure'
run 'getprop persist.sys.locale'
run 'getprop persist.sys.timezone'
run 'getprop | sort'

section "REDE - INTERFACES"
run 'ip addr show'
run 'ip link show'
run 'ip route show'
run 'ip -6 route show'
run 'ip route get 1.1.1.1'
if [ "$IFACE" != "desconhecida" ]; then
    run "ip addr show $IFACE"
    readfile "/sys/class/net/$IFACE/address"
    readfile "/sys/class/net/$IFACE/operstate"
    readfile "/sys/class/net/$IFACE/mtu"
    readfile "/sys/class/net/$IFACE/speed"
fi
run "ip addr show $IFACE 2>/dev/null | awk '/inet / {print \$2}' | cut -d/ -f1"
run "ip -6 addr show $IFACE 2>/dev/null | awk '/inet6/ {print \$2}'"
run "ip route 2>/dev/null | awk '/default/ {print \$3}'"
run 'getprop net.dns1; getprop net.dns2; getprop net.dns3; getprop net.dns4'
run 'getprop | grep -i "dns\|wifi\|wlan\|net\." | sort'
run 'cat /proc/net/route'
run 'cat /proc/net/dev'
run 'cat /proc/net/arp'
run 'ss -tunap 2>/dev/null || netstat -tunap 2>/dev/null || true'

section "WI-FI / BLUETOOTH / CONECTIVIDADE"
run 'cmd wifi status 2>/dev/null || dumpsys wifi 2>/dev/null | head -200 || true'
run 'cmd connectivity airplane-mode 2>/dev/null || true'
run 'dumpsys connectivity 2>/dev/null | head -250 || true'
run 'dumpsys bluetooth_manager 2>/dev/null | head -200 || cmd bluetooth_manager 2>/dev/null || true'
run 'settings get global airplane_mode_on 2>/dev/null || true'
run 'settings get global wifi_on 2>/dev/null || true'
run 'settings get global bluetooth_on 2>/dev/null || true'

section "BATERIA / ENERGIA"
run 'dumpsys battery 2>/dev/null || true'
run 'settings get global low_power 2>/dev/null || true'
readfile '/sys/class/power_supply/battery/capacity'
readfile '/sys/class/power_supply/battery/status'
readfile '/sys/class/power_supply/battery/health'
readfile '/sys/class/power_supply/battery/temp'
readfile '/sys/class/power_supply/battery/voltage_now'
readfile '/sys/class/power_supply/battery/current_now'

section "CPU / MEMÓRIA / PROCESSOS"
run 'cat /proc/cpuinfo'
run 'cat /proc/meminfo'
run 'free 2>/dev/null || toybox free 2>/dev/null || true'
run 'uptime'
run 'top -b -n 1 2>/dev/null | head -80 || true'
run 'ps -A 2>/dev/null | head -200 || ps 2>/dev/null | head -200 || true'
run 'cat /proc/loadavg'
run 'cat /proc/stat | head -30'

section "ARMAZENAMENTO / MONTAGENS"
run 'df 2>/dev/null || true'
run 'df -h 2>/dev/null || true'
run 'mount | head -250'
run 'cat /proc/mounts | head -250'
run 'ls -la / 2>/dev/null'
run 'ls -la /storage 2>/dev/null'
run 'ls -la /sdcard 2>/dev/null'

section "TELA / UI / CONFIGURAÇÕES"
run 'wm size 2>/dev/null || true'
run 'wm density 2>/dev/null || true'
run 'cmd uimode night 2>/dev/null || true'
run 'settings get system screen_brightness 2>/dev/null || true'
run 'settings get system accelerometer_rotation 2>/dev/null || true'
run 'settings get system user_rotation 2>/dev/null || true'
run 'settings get global window_animation_scale 2>/dev/null || true'
run 'settings get global transition_animation_scale 2>/dev/null || true'
run 'settings get global animator_duration_scale 2>/dev/null || true'
run 'dumpsys display 2>/dev/null | head -250 || true'

section "PACOTES / APPS"
run 'pm list packages 2>/dev/null | head -500 || true'
run 'pm list packages -3 2>/dev/null | head -500 || true'
run 'pm list packages -s 2>/dev/null | head -500 || true'
run 'pm list users 2>/dev/null || true'
run 'cmd package list features 2>/dev/null | head -300 || true'
run 'cmd package list permissions 2>/dev/null | head -300 || true'

section "SENSORES / CÂMERAS / MÍDIA"
run 'dumpsys sensorservice 2>/dev/null | head -250 || true'
run 'dumpsys media.camera 2>/dev/null | head -250 || true'
run 'dumpsys audio 2>/dev/null | head -250 || true'
run 'dumpsys vibrator 2>/dev/null | head -120 || true'

section "SERVIÇOS ANDROID"
run 'service list 2>/dev/null | head -300 || true'
run 'cmd -l 2>/dev/null || true'
run 'dumpsys activity activities 2>/dev/null | head -250 || true'
run 'dumpsys window 2>/dev/null | head -250 || true'
run 'dumpsys notification 2>/dev/null | head -250 || true'

section "SEGURANÇA / CONTAS / USUÁRIO"
run 'settings get secure lock_screen_locking_enabled 2>/dev/null || true'
run 'settings get secure install_non_market_apps 2>/dev/null || true'
run 'settings get global adb_enabled 2>/dev/null || true'
run 'settings get global development_settings_enabled 2>/dev/null || true'
run 'cmd user list 2>/dev/null || true'
run 'dumpsys user 2>/dev/null | head -200 || true'

section "LOGS LIMITADOS"
run 'logcat -d -t 200 2>/dev/null || true'
run 'dmesg 2>/dev/null | tail -200 || true'

section "FIM"
printf 'Relatório salvo em: %s\n' "$OUT" | tee -a "$OUT"
