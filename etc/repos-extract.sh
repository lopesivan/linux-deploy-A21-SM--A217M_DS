#!/bin/sh
set -eu

# ----------------------------------------------------------------------------
# repos-extract.sh — extrai tarballs, configura repos bare e ajusta permissões
# uso: sudo ./repos-extract.sh <grupo>
# ----------------------------------------------------------------------------

RED='\033[0;31m'
GRN='\033[0;32m'
YLW='\033[0;33m'
BLU='\033[0;34m'
CYN='\033[0;36m'
BLD='\033[1m'
RST='\033[0m'

log_info() { printf "${BLU}  ::${RST} %s\n" "$*"; }
log_ok() { printf "${GRN}  ✔ ${RST} %s\n" "$*"; }
log_skip() { printf "${YLW}  ⚠ ${RST} %s\n" "$*"; }
log_err() { printf "${RED}  ✘ ${RST} %s\n" "$*" >&2; }
log_head() { printf "\n${BLD}${CYN}==> %s${RST}\n" "$*"; }
log_cmd() { printf "  ${YLW}\$${RST} %s\n" "$*"; }

die() {
    log_err "$*"
    exit 1
}

# ----------------------------------------------------------------------------
# args e verificações
# ----------------------------------------------------------------------------

[ "$#" -eq 1 ] || die "uso: $0 <nome-da-pasta>"

if [ "$(id -u)" -ne 0 ]; then
    log_err "este script precisa ser executado como root."
    printf "\n  use: ${CYN}sudo $0 $*${RST}\n\n" >&2
    exit 1
fi

HOST=celular
OWNER_USER=android
OWNER_GID=${OWNER_USER}
OWNER="${OWNER_USER}:${OWNER_GID}"
GROUP="$1"
DEST="/home/android/www/git/$GROUP"

mkdir -p /sdcard_externo/git/$GROUP
printf "\n${BLD}backup${RST}: ${CYN}%s${RST}\n" "/sdcard_externo/git/$GROUP"

mkdir -p "$DEST"

printf "\n${BLD}repos-extract${RST} — grupo: ${CYN}%s${RST}\n" "$GROUP"
printf "  destino : ${CYN}%s${RST}\n\n" "$DEST"

# ----------------------------------------------------------------------------
# extração dos tarballs
# ----------------------------------------------------------------------------

found=0
for f in /sdcard/Download/*.tar.gz; do
    [ -f "$f" ] || continue
    found=$((found + 1))
    basename=$(basename "$f")

    log_head "save tarball"
    log_info "/sdcard_externo/git/$GROUP/${basename}"
    log_cmd "cp $f /sdcard_externo/git/$GROUP/"
    cp "$f" "/sdcard_externo/git/$GROUP/"

    log_head "extraindo tarball"
    log_info "extraindo: ${basename}"
    log_cmd "tar -xzf $f -C $DEST"
    tar -xzf "$f" -C "$DEST"

    sleep .5 # uma pausa ...
    log_head "removendo: $f"
    log_cmd "rm -rf $f"
    rm -rf "$f"

    tmp="${f##*/}"
    src="$DEST/${tmp%.tar.gz}"
    dst="$DEST/${basename%.git.*}.git"

    log_cmd "mv $src $dst"
    mv "$src" "$dst"

    log_ok "${basename} → $(basename "$dst")"
done

[ "$found" -gt 0 ] || log_skip "nenhum tarball encontrado em /sdcard/Download/"

# ----------------------------------------------------------------------------
# configuração dos repos bare
# ----------------------------------------------------------------------------

log_head "configurando repositórios"

for repo in "$DEST"/*.git; do
    [ -d "$repo" ] || continue
    name=$(basename "$repo")

    log_info "configurando: ${name}"

    log_cmd "git --git-dir=$repo config http.receivepack true"
    git --git-dir="$repo" config http.receivepack true

    sleep .5 # uma pausa ...

    touch "$repo/git-daemon-export-ok"

    log_ok "${name}"
    printf "  ${CYN}git clone http://%s/git/%s${RST}\n" \
        "$HOST" "${repo#*git/}"
done

# ----------------------------------------------------------------------------
# permissões
# ----------------------------------------------------------------------------

log_head "ajustando permissões"
log_cmd "chown -R ${OWNER} $DEST"
chown -R "${OWNER}" "$DEST"
log_ok "chown -R ${OWNER} aplicado"

# ----------------------------------------------------------------------------
# listagem final
# ----------------------------------------------------------------------------

log_head "repositórios em ${DEST}"
find "$DEST" -maxdepth 1 -type d -name '*.git' | sort | while IFS= read -r r; do
    sleep .5 # uma pausa ...
    printf "  ${GRN}✔${RST}  %s\n" "$(basename "$r")"
done

printf "\n${BLD}${GRN}pronto.${RST}\n\n"

# lista repositorios
for repo in "$DEST"/*.git; do
    printf "  ${CYN}git clone http://%s/git/%s${RST}\n" \
        "$HOST" "${repo#*git/}"
done

exit 0
