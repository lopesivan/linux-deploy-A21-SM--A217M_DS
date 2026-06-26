ivan*:  /home/ivan/Android/16/projetos/A21s-SM-A217M_DS/android-deploy-fix main !2 ?28
$ make start
spawn adb shell
a21s:/ $ su
a21s:/ # cd /data/data/ru.meefik.linuxdeploy/files
port PATH=$PATH:/data/da21s:/data/data/ru.meefik.linuxdeploy/files # export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin
a21s:/data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux start
The container is not mounted.
1|a21s:/data/data/ru.meefik.linuxdeploy/files # exit
1|a21s:/ $ exit
ivan*:  /home/ivan/Android/16/projetos/A21s-SM-A217M_DS/android-deploy-fix main !2 ?28
$ make m
menu      montando
ivan*:  /home/ivan/Android/16/projetos/A21s-SM-A217M_DS/android-deploy-fix main !2 ?28
$ make montando start
spawn adb shell
a21s:/ $ su
a21s:/ # cd /data/data/ru.meefik.linuxdeploy/files
 a21s:/data/data/ru.meefik.linuxdeploy/files # export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin
sa21s:/data/data/ru.meefik.linuxdeploy/files # setenforce 0
tup -a | grep '/data/local/linux.img' | cut -d: -f1); do losetup -d $l; done
rm -f /data/local/linux.img
rm -rf /data/local/testlinux
sh ./cli.sh -d -p linux deploy
sh ./cli.sh -p linux status
exit
a21s:/data/data/ru.meefik.linuxdeploy/files # getenforce
Permissive
a21s:/data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux stop -u
The container is not mounted.
1|a21s:/data/data/ru.meefik.linuxdeploy/files # umount /data/local/testlinux 2>/dev/null
1|a21s:/data/data/ru.meefik.linuxdeploy/files # umount /data/local/linux 2>/dev/null
1|a21s:/data/data/ru.meefik.linuxdeploy/files # losetup -a
/dev/block/loop39: [64809]:270 (), offset 4096, sizelimit 5632000
/dev/block/loop38: [64809]:268 (), offset 4096, sizelimit 5128192
/dev/block/loop37: [64809]:261 (), offset 4096, sizelimit 23330816
/dev/block/loop36: [64768]:66 (), offset 4096, sizelimit 6012928
/dev/block/loop35: [64768]:90 (), offset 4096, sizelimit 1130496
/dev/block/loop34: [64809]:260 (), offset 4096, sizelimit 274432
/dev/block/loop33: [64809]:250 (), offset 4096, sizelimit 33083392
/dev/block/loop32: [64809]:248 (), offset 4096, sizelimit 7221248
/dev/block/loop31: [64809]:240 (), offset 4096, sizelimit 25747456
/dev/block/loop30: [64809]:239 (), offset 4096, sizelimit 569344
/dev/block/loop29: [64809]:231 (), offset 4096, sizelimit 27955200
/dev/block/loop28: [64768]:87 (), offset 4096, sizelimit 856064
/dev/block/loop27: [64809]:228 (), offset 4096, sizelimit 7802880
/dev/block/loop26: [64809]:216 (), offset 4096, sizelimit 43671552
/dev/block/loop25: [64768]:69 (), offset 4096, sizelimit 40714240
/dev/block/loop24: [64809]:215 (), offset 4096, sizelimit 847872
/dev/block/loop23: [64809]:206 (), offset 4096, sizelimit 29413376
/dev/block/loop22: [64809]:203 (), offset 4096, sizelimit 11362304
/dev/block/loop21: [64809]:201 (), offset 4096, sizelimit 3612672
/dev/block/loop20: [64809]:189 (), offset 4096, sizelimit 8527872
/dev/block/loop19: [64809]:192 (), offset 4096, sizelimit 31199232
/dev/block/loop18: [64809]:182 (), offset 4096, sizelimit 20676608
/dev/block/loop17: [64768]:77 (), offset 4096, sizelimit 3428352
/dev/block/loop16: [64809]:179 (), offset 4096, sizelimit 7528448
/dev/block/loop10: [64809]:171 (), offset 4096, sizelimit 1970176
/dev/block/loop5: [64809]:160 (), offset 4096, sizelimit 393216
/dev/block/loop15: [64768]:81 (), offset 4096, sizelimit 1400832
/dev/block/loop9: [64768]:68 (), offset 4096, sizelimit 15888384
/dev/block/loop11: [64768]:58 (), offset 4096, sizelimit 274432
/dev/block/loop6: [64809]:161 (), offset 4096, sizelimit 24133632
/dev/block/loop12: [64809]:172 (), offset 4096, sizelimit 4251648
/dev/block/loop7: [64768]:82 (), offset 4096, sizelimit 12668928
/dev/block/loop2: [64768]:87 (), offset 4096, sizelimit 856064
/dev/block/loop0: [64768]:82 (), offset 4096, sizelimit 12668928
/dev/block/loop13: [64768]:84 (), offset 4096, sizelimit 1159168
/dev/block/loop1: [64768]:69 (), offset 4096, sizelimit 40714240
/dev/block/loop14: [64809]:174 (), offset 4096, sizelimit 14487552
/dev/block/loop4: [64809]:97 (), offset 4096, sizelimit 10014720
/dev/block/loop3: [64768]:90 (), offset 4096, sizelimit 1130496
/dev/block/loop8: [64809]:168 (), offset 4096, sizelimit 10932224
or l in $(losetup -a | grep '/data/local/linux.img' | cut -d: -f1); do losetup -d $l; done                                   <
a21s:/data/data/ru.meefik.linuxdeploy/files # rm -f /data/local/linux.img
a21s:/data/data/ru.meefik.linuxdeploy/files # rm -rf /data/local/testlinux
a21s:/data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
:: Installing bootstrap/rootfs ...
Checking installation path ... done
Making new disk image (20480 MB) ... done
Making file system (ext4) ... done
Checking file system ... done
Mounting the container:
/ ... done
/proc ... done
/sys ... done
/dev ... done
/dev/shm ... skip
/dev/pts ... done
/dev/tty ... done
## bootstrap/alpine : do_install && do_configure
:: Installing bootstrap/alpine ...
Retrieving rootfs archive ... done
## core/emulator : do_install && do_configure
## core/mnt : do_install && do_configure
:: Configuring core/mnt ...
## core/net : do_install && do_configure
:: Configuring core/net ...
Installing packages:
[fetch https://dl-cdn.alpinelinux.org/alpine/v3.24/community/aarch64/APKINDEX.tar.gz]exit
v3.24.0-15-gd714b2b179a [https://dl-cdn.alpinelinux.org/alpine/v3.24/main]
v3.24.0-31-g801a33eb0b3 [https://dl-cdn.alpinelinux.org/alpine/v3.24/community]
OK: 28536 distinct packages available
(1/8) Installing libmd (1.2.0-r0)
(2/8) Installing libbsd (0.12.2-r0)
(3/8) Installing skalibs-libs (2.15.0.0-r0)
(4/8) Installing utmps-libs (0.1.3.3-r0)
(5/8) Installing linux-pam (1.7.1-r2)
(6/8) Installing shadow (4.18.0-r1)
(7/8) Installing sudo (1.9.17_p2-r1)
(8/8) Installing tzdata (2026b-r0)
Executing busybox-1.37.0-r31.trigger
OK: 16.3 MiB in 24 packages
## core/emulator : do_install && do_configure
## core/motd : do_install && do_configure
:: Configuring core/motd ...
## core/hosts : do_install && do_configure
:: Configuring core/hosts ...
## core/hostname : do_install && do_configure
:: Configuring core/hostname ...
## core/mnt : do_install && do_configure
:: Configuring core/mnt ...
## core/net : do_install && do_configure
:: Configuring core/net ...
## core/timezone : do_install && do_configure
:: Configuring core/timezone ...
## core/su : do_install && do_configure
:: Configuring core/su ...
## core/locale : do_install && do_configure
:: Configuring core/locale ...
## core/aid : do_install && do_configure
:: Configuring core/aid ...
spawn adb shell
a21s:/ $ su
a21s:/ # cd /data/data/ru.meefik.linuxdeploy/files
t a21s:/data/data/ru.meefik.linuxdeploy/files # export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin
a21s:/data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux start
:: Mounting partitions:
/storage/self/primary ... done
/storage/6166-6564 ... done
/product ... done
/apex ... done
/system ... done
/system_ext ... done
/vendor ... done
:: Configuring core/mnt ...
:: Configuring core/net ...
:: Starting extra/ssh ... fail
a21s:/data/data/ru.meefik.linuxdeploy/files # exit
a21s:/ $ exit

