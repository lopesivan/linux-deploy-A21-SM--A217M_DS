#!/usr/bin/env bash
set -e
set -u
set -o pipefail

test $# -eq 2 || {
    echo "Uso: $(basename "$0") <grupo> <repositorio>" >&2
    exit 1
}

group="$1"
repo="$2"

root="/home/android/www/git"
dir="$root/$group"
bare="$dir/$repo.git"

mkdir -p "$dir"

test ! -d "$bare" || {
    echo "ERRO: repositório já existe: $bare" >&2
    exit 1
}

git init --bare "$bare"

git --bare --git-dir="$bare" config http.receivepack true
touch "$bare/git-daemon-export-ok"

chown -R android:android "$bare"
chmod -R ug+rwX "$bare"

echo "Repositório criado:"
echo "  $bare"

