#!/system/bin/sh

su -c '
chroot /data/local/mnt /bin/ash <<EOF
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$PATH
ip addr show wlan0
EOF
' |
    awk "/inet / {print \$2}" |
    cut -d/ -f1
