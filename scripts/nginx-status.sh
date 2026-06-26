#!/system/bin/sh

su -c '
chroot /data/local/mnt /bin/ash <<EOF
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$PATH
export TMPDIR=/tmp

make -C /home/android/control/nginx status
EOF
'

# make -C /home/android/control/nginx start
# make -C /home/android/control/nginx stop
# make -C /home/android/control/nginx restart
# make -C /home/android/control/nginx log
# make -C /home/android/control/nginx test
# make -C /home/android/control/nginx backend
# make -C /home/android/control/nginx conf
# make -C /home/android/control/nginx error
# make -C /home/android/control/nginx git-http-backend
