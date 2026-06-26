#!/system/bin/sh

su -c \
    '
    chroot /data/local/mnt /bin/ash \
    -c "export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$PATH;
    su android -s /bin/bash \
    -c \"
        cd;
        whoami;
        pwd;
        id
    \""
'
