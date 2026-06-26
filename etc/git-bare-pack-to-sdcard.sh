#!/usr/bin/env bash
set -e
set -u
set -o pipefail

test "$(id -u)" -eq 0 || {
    echo "ERRO: este script deve ser executado como root." >&2
    exit 1
}

test $# -eq 1 || {
    echo "Uso: $(basename "$0") <repositorio-bare>" >&2
    exit 1
}

repo_dir="$1"

test -d "$repo_dir" || {
    echo "ERRO: diretório não existe: $repo_dir" >&2
    exit 1
}

test -f "$repo_dir/HEAD" || {
    echo "ERRO: não parece ser um repositório bare." >&2
    exit 1
}

test -d "$repo_dir/objects" || {
    echo "ERRO: não parece ser um repositório bare." >&2
    exit 1
}

BASE=/home/android/www/git
DEST=/sdcard_externo/git
NUM=$$

: ${repo_dir#$BASE/}
rel=$_

group=${rel%%/*}
repo=${rel##*/}

mkdir -p "$DEST/$group"

cd "$(dirname "$repo_dir")"

tar czvf \
    "$DEST/$group/$repo.$NUM.tar.gz" \
    "$repo"

chown android:android \
    "$DEST/$group/$repo.$NUM.tar.gz"

echo
echo "Arquivo criado:"
echo "$DEST/$group/$repo.$NUM.tar.gz"

