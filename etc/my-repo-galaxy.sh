#!/bin/sh
set -eu

BASE_DIR="/home/android/www/git"
HOST="192.168.2.103"
UID=$(id | cut -d= -f2 | cut -d'(' -f1 | cut -d' ' -f1)
GID=$(id | cut -d= -f3 | cut -d'(' -f1 | cut -d' ' -f1)
OWNER="$UID:$GID"

die() {
    echo "erro: $*" >&2
    exit 1
}

[ "${#}" -eq 1 ] || die "uso: $0 <nome-do-repositório>"

repo="${1}"
repo="${repo%.git}" # remove .git se o usuário passar
repo="${repo##*/}"  # remove path acidental tipo foo/bar

[ -n "$repo" ] || die "nome de repositório inválido"

git_dir="${BASE_DIR}/${repo}.git"

[ ! -e "$git_dir" ] || die "já existe: $git_dir"

git init --bare "$git_dir"
git --git-dir="$git_dir" config http.receivepack true
touch "${git_dir}/git-daemon-export-ok"
chown -R "$OWNER" "$git_dir"

echo "criado: http://${HOST}/git/${repo}.git"

exit 0
