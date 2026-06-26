#!/bin/sh
set -eu

UID=$(id | cut -d= -f2 | cut -d'(' -f1 | cut -d' ' -f1)
GID=$(id | cut -d= -f3 | cut -d'(' -f1 | cut -d' ' -f1)
OWNER="$UID:$GID"

[ "$#" -eq 1 ] || {
    echo "uso: $0 <nome-da-pasta>" >&2
    exit 1
}

if [ "$(id -u)" -ne 0 ]; then
    echo "Este script precisa ser executado como root." >&2
    echo >&2
    echo "Use:" >&2
    echo "    sudo $0 $*" >&2
    exit 1
fi

GROUP="$1"
DEST="/home/android/www/git/$GROUP"

mkdir -p "$DEST"

echo "Destino: $DEST"
echo

for f in /sdcard/Download/*.git.tar.gz; do
    [ -f "$f" ] || continue

    echo "extraindo: $(basename "$f")"

    tar -xzf "$f" -C "$DEST"
    rm -f "$f"
done

echo

find "$DEST" -type d -name '*.git' | while read -r repo; do
    echo "configurando: $repo"

    git --git-dir="$repo" config http.receivepack true
    touch "$repo/git-daemon-export-ok"
done

echo
echo "ajustando permissões..."

chown "$OWNER" "$DEST"

echo
echo "pronto."
echo

find "$DEST" -type d -name '*.git' | sort

exit 0
