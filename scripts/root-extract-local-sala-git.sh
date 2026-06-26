#!/system/bin/sh

su -c '
chroot /data/local/mnt /bin/ash <<EOF
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$PATH

/home/android/control/bin/extract-local-sala.sh
EOF
'
