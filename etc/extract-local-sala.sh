#!/usr/bin/env bash
set -e # Encerra em caso de erro
set -u # Trata variáveis não definidas como erro
set -o pipefail

for d in \
    /sdcard_externo/git/local-sala; do
    find "$d" -name \*.tar.gz |
        while read line; do
            echo = $line =
            : ${line##*git/}
            dir=${_%%/*}
            echo $dir
            test ! -d "/home/android/www/git" && mkdir "/home/android/www/git"
            cd /home/android/www/git
            test ! -d "$dir" && mkdir "$dir"
            cd $dir
            echo "extraindo: $line"
            tar xvzf $line
            sleep 1

            : ${line##*/}
            src=${_%.tar.gz}
            : ${line##*/}
            out=${_%.git*}
            ls -l
            test -d ${out}.git && rm -rf ${out}.git
            mv ${src} ${out}.git

            cd ${out}.git
            git --bare config http.receivepack true
            git --bare config --get http.receivepack
            touch /home/android/www/git/${dir}/${out}.git/git-daemon-export-ok
            sleep .5
            chown -R android:android /home/android/www/git/${dir}/${out}.git
            sleep .5
            chmod -R ug+rwX /home/android/www/git/${dir}/${out}.git

        done
done

chown -R android:android /home/android/www/git

exit 0
