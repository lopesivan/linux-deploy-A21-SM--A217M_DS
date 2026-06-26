#!/system/bin/sh

su -c '
chroot /data/local/mnt /bin/ash <<EOF
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$PATH
export TMPDIR=/tmp

make -C /home/android/control/nginx fcgi-restart
EOF
'
