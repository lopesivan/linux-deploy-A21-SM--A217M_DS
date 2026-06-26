a21s /data/data/ru.meefik.linuxdeploy/files/bin # export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin

a21s /data/data/ru.meefik.linuxdeploy/files/bin # wget --help
BusyBox v1.31.1-meefik (2019-12-29 23:44:17 MSK) multi-call binary.

Usage: wget [-c|--continue] [--spider] [-q|--quiet] [-O|--output-document FILE]
	[-o|--output-file FILE] [--header 'header: value'] [-Y|--proxy on/off]
	[-P DIR] [-S|--server-response] [-U|--user-agent AGENT] [-T SEC] URL...

Retrieve files via HTTP or FTP

	--spider	Only check URL existence: $? is 0 if exists
	-c		Continue retrieval of aborted transfer
	-q		Quiet
	-P DIR		Save to DIR (default .)
	-S    		Show server response
	-T SEC		Network read timeout is SEC seconds
	-O FILE		Save to FILE ('-' for stdout)
	-o FILE		Log messages to FILE
	-U STR		Use STR for User-Agent header
	-Y on/off	Use proxy
a21s /data/data/ru.meefik.linuxdeploy/files/bin #


a21s /data/data/ru.meefik.linuxdeploy/files/bin # pwd
/data/data/ru.meefik.linuxdeploy/files/bin
a21s /data/data/ru.meefik.linuxdeploy/files/bin # export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin

a21s /data/data/ru.meefik.linuxdeploy/files/bin # wget --help
BusyBox v1.31.1-meefik (2019-12-29 23:44:17 MSK) multi-call binary.

Usage: wget [-c|--continue] [--spider] [-q|--quiet] [-O|--output-document FILE]
	[-o|--output-file FILE] [--header 'header: value'] [-Y|--proxy on/off]
	[-P DIR] [-S|--server-response] [-U|--user-agent AGENT] [-T SEC] URL...

Retrieve files via HTTP or FTP

	--spider	Only check URL existence: $? is 0 if exists
	-c		Continue retrieval of aborted transfer
	-q		Quiet
	-P DIR		Save to DIR (default .)
	-S    		Show server response
	-T SEC		Network read timeout is SEC seconds
	-O FILE		Save to FILE ('-' for stdout)
	-o FILE		Log messages to FILE
	-U STR		Use STR for User-Agent header
	-Y on/off	Use proxy
a21s /data/data/ru.meefik.linuxdeploy/files/bin # cd ..
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
The container is already mounted.
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
The container is already mounted.
a21s /data/data/ru.meefik.linuxdeploy/files #


a21s /data/data/ru.meefik.linuxdeploy/files # ls /data/local/
linux  linux.img  mnt  selinux.sh  testlinux  tests  tmp  traces
a21s /data/data/ru.meefik.linuxdeploy/files # ls -l /data/local/linux.img
-rw-r--r-- 1 root root 10737418240 2026-06-07 17:14 /data/local/linux.img
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
The container is already mounted.
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux stop
:: Stopping extra/ssh ... done
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux unmount
Linux Deploy 2.5.1
(c) 2012-2019 Anton Skshidlevsky, GPLv3

USAGE:
   cli.sh [OPTIONS] COMMAND ...

OPTIONS:
   -p NAME - configuration profile
   -d - enable debug mode
   -t - enable trace mode

COMMANDS:
   config [...] [PARAMETERS] [NAME ...] - configuration management
      - without parameters displays a list of configurations
      -r - remove the current configuration
      -i FILE - import the configuration
      -x - dump of the current configuration
      -l - list of dependencies for the specified or are connected components
      -a - list of all components without check compatibility
   deploy [...] [PARAMETERS] [-n NAME] [NAME ...] - install the distribution and included components
      -m - mount the container before deployment
      -i - install without configure
      -c - configure without install
      -n NAME - skip installation of this component
   import FILE|URL - import a rootfs into the current container from archive (tgz, tbz2 or txz)
   export FILE - export the current container as a rootfs archive (tgz, tbz2 or txz)
   shell [-u USER] [COMMAND] - execute the specified command in the container, by default /bin/bash
      -u USER - switch to the specified user
   mount - mount the container
   umount - unmount the container
   start [-m] [NAME ...] - start all included or only specified components
      -m - mount the container before start
   stop [-u] [NAME ...] - stop all included or only specified components
      -u - unmount the container after stop
   status [NAME ...] - display the status of the container and components
   help [NAME ...] - show this help or help of components

a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux status
Device: SM-A217M
Android: 16
Architecture: aarch64
Kernel: 4.19.325-gdf3478262680
Memory: 39/3708 MB
Swap: 910/2047 MB
SELinux: inactive
Loop devices: yes
Support binfmt_misc: no
Supported FS: cramfs erofs exfat ext2 ext3 ext4 f2fs fuseblk msdos ntfs sdfat vfat
Installed system: unknown
Status of components:
:: extra/ssh ... stopped
Mounted parts:
* /
* /proc
* /sys
* /dev
* /dev/shm
* /dev/pts
a21s /data/data/ru.meefik.linuxdeploy/files #



000000000000000
Agora o Linux Deploy está dizendo:

```text
The container is already mounted.
```

Ou seja: ele não está tentando instalar porque acha que o container já está montado.

Limpe o estado atual:

```sh
cd /data/data/ru.meefik.linuxdeploy/files

sh ./cli.sh -p linux stop
sh ./cli.sh -p linux unmount
```

Se `unmount` não existir, faça manualmente:

```sh
mount | grep linux
mount | grep loop
```

Depois desmonte tudo que apontar para `/data/local/linux.img` ou para o diretório do Linux Deploy:

```sh
umount /data/local/testlinux 2>/dev/null
umount /data/local/linux 2>/dev/null
umount /data/local/debian 2>/dev/null
losetup -d /dev/block/loop40 2>/dev/null
```

Agora veja se ainda está montado:

```sh
mount | grep -E 'linux|loop|debian'
losetup -a
```

Depois rode:

```sh
setenforce 0
export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin
sh ./cli.sh -d -p linux deploy
```

Se ele continuar dizendo “already mounted”, apague o diretório de montagem do perfil:

```sh
find /data/data/ru.meefik.linuxdeploy -name "*.pid" -o -name "*.lock"
```

e me mande a saída.

O ponto agora não é mais ext4 nem BusyBox. O Linux Deploy ficou com **estado preso**, achando que o container ainda está montado.
0000000000000000000000000000000

a21s /data/data/ru.meefik.linuxdeploy/files # ls /data/local/
linux  linux.img  mnt  selinux.sh  testlinux  tests  tmp  traces
a21s /data/data/ru.meefik.linuxdeploy/files # ls -l /data/local/linux.img
-rw-r--r-- 1 root root 10737418240 2026-06-07 17:14 /data/local/linux.img
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
The container is already mounted.
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux stop
:: Stopping extra/ssh ... done
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux unmount
Linux Deploy 2.5.1
(c) 2012-2019 Anton Skshidlevsky, GPLv3

USAGE:
   cli.sh [OPTIONS] COMMAND ...

OPTIONS:
   -p NAME - configuration profile
   -d - enable debug mode
   -t - enable trace mode

COMMANDS:
   config [...] [PARAMETERS] [NAME ...] - configuration management
      - without parameters displays a list of configurations
      -r - remove the current configuration
      -i FILE - import the configuration
      -x - dump of the current configuration
      -l - list of dependencies for the specified or are connected components
      -a - list of all components without check compatibility
   deploy [...] [PARAMETERS] [-n NAME] [NAME ...] - install the distribution and included components
      -m - mount the container before deployment
      -i - install without configure
      -c - configure without install
      -n NAME - skip installation of this component
   import FILE|URL - import a rootfs into the current container from archive (tgz, tbz2 or txz)
   export FILE - export the current container as a rootfs archive (tgz, tbz2 or txz)
   shell [-u USER] [COMMAND] - execute the specified command in the container, by default /bin/bash
      -u USER - switch to the specified user
   mount - mount the container
   umount - unmount the container
   start [-m] [NAME ...] - start all included or only specified components
      -m - mount the container before start
   stop [-u] [NAME ...] - stop all included or only specified components
      -u - unmount the container after stop
   status [NAME ...] - display the status of the container and components
   help [NAME ...] - show this help or help of components

a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux status
Device: SM-A217M
Android: 16
Architecture: aarch64
Kernel: 4.19.325-gdf3478262680
Memory: 39/3708 MB
Swap: 910/2047 MB
SELinux: inactive
Loop devices: yes
Support binfmt_misc: no
Supported FS: cramfs erofs exfat ext2 ext3 ext4 f2fs fuseblk msdos ntfs sdfat vfat
Installed system: unknown
Status of components:
:: extra/ssh ... stopped
Mounted parts:
* /
* /proc
* /sys
* /dev
* /dev/shm
* /dev/pts
a21s /data/data/ru.meefik.linuxdeploy/files #


Agora temos um diagnóstico muito melhor.

O comando:

```text
Installed system: unknown
```

é a chave do problema.

O Linux Deploy conseguiu:

✅ montar a imagem
✅ montar `/proc`
✅ montar `/sys`
✅ montar `/dev`
✅ montar `/dev/pts`
✅ montar `/dev/shm`

Mas não encontrou um Linux instalado dentro da imagem.

Por isso:

```text
The container is already mounted.
```

e ao mesmo tempo:

```text
Installed system: unknown
```

---

Vamos olhar dentro da imagem.

Monte-a novamente:

```sh
setenforce 0

mkdir -p /data/local/testlinux

losetup /dev/block/loop40 /data/local/linux.img
mount -t ext4 /dev/block/loop40 /data/local/testlinux
```

Agora:

```sh
ls -la /data/local/testlinux
```

e:

```sh
find /data/local/testlinux -maxdepth 2 | head -50
```

---

Se aparecer apenas:

```text
lost+found
```

então o rootfs nunca foi instalado.

Nesse caso execute:

```sh
cd /data/data/ru.meefik.linuxdeploy/files

sh ./cli.sh -d -p linux config -x
```

e me mostre a saída.

---

Outra possibilidade:

O Linux Deploy baixou o rootfs para cache mas não conseguiu extraí-lo.

Veja:

```sh
find /data/data/ru.meefik.linuxdeploy -iname "*.tar*" -o -iname "*.tgz" -o -iname "*.txz"
```

e:

```sh
find /data/data/ru.meefik.linuxdeploy -type f | grep rootfs
```

---

O que vejo até agora:

```text
SELinux: resolvido
Loop: OK
Ext4: OK
Imagem: OK
Mount: OK
SSH: instalado
Sistema Linux: NÃO instalado
```

Então estamos muito além do erro inicial. Agora precisamos descobrir por que o Debian não foi extraído para dentro de `linux.img`.

Mostre primeiro:

```sh
ls -la /data/local/testlinux
```

porque isso vai dizer imediatamente se a imagem está vazia ou se há um rootfs parcialmente instalado.



a21s /data/data/ru.meefik.linuxdeploy/files # losetup /dev/block/loop40 /data/local/linux.img
losetup: /dev/block/loop40=/data/local/linux.img: Device or resource busy


Isso significa que a imagem **já está associada** a algum loop device.

Veja qual:

```sh
losetup -a
```

Provavelmente vai aparecer algo como:

```text
/dev/block/loop40: /data/local/linux.img
```

Então **não rode `losetup` de novo**. Monte direto:

```sh
mount -t ext4 /dev/block/loop40 /data/local/testlinux
```

Se disser que já está montado, veja onde:

```sh
mount | grep linux.img
mount | grep loop40
```

Depois liste o conteúdo:

```sh
ls -la /data/local/testlinux
```

Se não souber qual loop está usando a imagem:

```sh
for i in /dev/block/loop*; do
  echo "== $i =="
  losetup "$i" 2>/dev/null
done
```

Para limpar tudo e começar de novo:

```sh
umount /data/local/testlinux 2>/dev/null
umount /data/local/linux 2>/dev/null
losetup -d /dev/block/loop40 2>/dev/null
losetup -a
```

Mas primeiro rode:

```sh
losetup -a
```

A mensagem `Device or resource busy` só quer dizer: **loop40 já está em uso**.



a21s /data/data/ru.meefik.linuxdeploy/files # mount | grep linux.img
mount | grep loop40
/dev/block/loop5 on /apex/com.android.healthfitness@361099999 type ext4 (ro,dirsync,seclabel,nodev,noatime,file=/data/local/linux.img)
/dev/block/loop5 on /apex/com.android.healthfitness type ext4 (ro,dirsync,seclabel,nodev,noatime,file=/data/local/linux.img)
/dev/block/loop40 on /data/local/mnt type ext4 (rw,seclabel,relatime)



Perfeito. Então a imagem já está ligada aqui:

```sh
/dev/block/loop40 -> /data/local/linux.img
```

Agora monte direto:

```sh
mkdir -p /data/local/testlinux
mount -t ext4 /dev/block/loop40 /data/local/testlinux
```

Se disser que já está montado, veja onde:

```sh
mount | grep loop40
mount | grep linux
```

Depois liste:

```sh
ls -la /data/local/testlinux
find /data/local/testlinux -maxdepth 2 | head -80
```

Se dentro aparecer só:

```text
lost+found
```

então o Linux Deploy montou a imagem, mas **não instalou o Debian dentro dela**.

Aí rode:

```sh
cd /data/data/ru.meefik.linuxdeploy/files
sh ./cli.sh -d -p linux config -x
```

e mande a saída. Isso vai mostrar a configuração real do perfil `linux`.



a21s /data/data/ru.meefik.linuxdeploy/files # mount -t ext4 /dev/block/loop40 /data/local/testlinux
a21s /data/data/ru.meefik.linuxdeploy/files # ls -la /data/local/testlinux
find /data/local/testlinux -maxdepth 2 | head -80
total 35
drwxr-xr-x 6 root root  4096 2026-06-07 17:06 .
drwxr-x--x 8 root root  3452 2026-06-07 15:57 ..
drwxr-xr-x 2 root root  4096 2026-06-07 17:06 dev
drwx------ 2 root root 16384 2026-06-07 17:06 lost+found
drwxr-xr-x 2 root root  4096 2026-06-07 17:06 proc
drwxr-xr-x 2 root root  4096 2026-06-07 17:06 sys
/data/local/testlinux
/data/local/testlinux/sys
/data/local/testlinux/lost+found
/data/local/testlinux/dev
/data/local/testlinux/proc



Confirmado: **o Debian não foi instalado**.

A imagem tem só:

```text
dev
proc
sys
lost+found
```

Faltam os diretórios reais de um rootfs:

```text
/bin
/etc
/usr
/var
/home
/root
/lib
```

Então o Linux Deploy apenas montou a imagem e criou pontos de montagem, mas **não baixou/extraiu o sistema base**.

Agora rode:

```sh
cd /data/data/ru.meefik.linuxdeploy/files
sh ./cli.sh -d -p linux config -x
```

Também rode:

```sh
find /data/data/ru.meefik.linuxdeploy -iname "*.tar*" -o -iname "*.tgz" -o -iname "*.txz"
```

Provável causa: perfil mal configurado ou download/rootfs não executado.

Para destravar, limpe e force instalação:

```sh
cd /data/data/ru.meefik.linuxdeploy/files

sh ./cli.sh -p linux stop -u
sh ./cli.sh -p linux deploy -i
```

Mas antes preciso ver o `config -x`, porque ele vai mostrar se está mesmo como Debian/arm64 ou se o perfil está vazio/incompleto.



a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux config -x
ARCH="aarch64"
DESKTOP="xfce"
DISK_SIZE="10240"
DISTRIB="alpine"
DNS=""
FB_ARGS="-dpi 100 -sharevts vt0"
FB_DEV="/dev/graphics/fb0"
FB_DISPLAY="0"
FB_FREEZE="none"
FB_INPUT="/dev/input/event0"
FB_REFRESH="true"
FS_TYPE="ext4"
GRAPHICS="vnc"
INCLUDE="bootstrap extra/ssh init"
INIT="run-parts"
INIT_ASYNC="false"
INIT_LEVEL="3"
INIT_PATH="/etc/rc.local"
INIT_USER="root"
LOCALE="C"
MOUNTS=""
NET_TRIGGER=""
POWER_TRIGGER=""
PRIVILEGED_USERS="android:aid_inet android:aid_sdcard_rw android:aid_graphics"
PULSE_HOST="127.0.0.1"
PULSE_PORT="4712"
SOURCE_PATH="http://dl-cdn.alpinelinux.org/alpine/"
SSH_ARGS=""
SSH_PORT="22"
SUITE="latest-stable"
TARGET_PATH="/data/local/linux.img"
TARGET_TYPE="file"
USER_NAME="android"
USER_PASSWORD="d1fb4774"
VNC_ARGS=""
VNC_DEPTH="16"
VNC_DISPLAY="0"
VNC_DPI="75"
VNC_HEIGHT="720"
VNC_WIDTH="1448"
X11_DISPLAY="0"
X11_HOST="127.0.0.1"
X11_SDL="false"
X11_SDL_DELAY="15"




Achamos o problema real:

```sh
DISTRIB="alpine"
SUITE="latest-stable"
SOURCE_PATH="http://dl-cdn.alpinelinux.org/alpine/"
```

Você não está instalando Debian. O perfil está configurado para **Alpine**.

E não apareceu rootfs baixado do Alpine:

```sh
find ... "*.tar*" ...
```

só encontrou CentOS/Fedora internos do Linux Deploy.

## Faça assim

Primeiro desmonte:

```sh
cd /data/data/ru.meefik.linuxdeploy/files

sh ./cli.sh -p linux stop -u
umount /data/local/testlinux 2>/dev/null
umount /data/local/linux 2>/dev/null
losetup -d /dev/block/loop40 2>/dev/null
```

Agora limpe a imagem, porque ela ficou só com `dev/proc/sys`:

```sh
rm -f /data/local/linux.img
```

Crie de novo:

```sh
dd if=/dev/zero of=/data/local/linux.img bs=1M count=10240
mke2fs -t ext4 -F /data/local/linux.img
```

Depois abra o Linux Deploy e ajuste o perfil:

```text
Distribution: Debian
Suite: stable ou bookworm
Architecture: arm64/aarch64
Installation type: File
Installation path: /data/local/linux.img
File system: ext4
SSH: enable
GUI: disable por enquanto
```

Antes de Deploy:

```sh
su
setenforce 0
export PATH=$PATH:/data/data/ru.meefik.linuxdeploy/files/bin
```

Então rode:

```sh
cd /data/data/ru.meefik.linuxdeploy/files
sh ./cli.sh -d -p linux deploy
```

Se quiser continuar com Alpine, tudo bem, mas aí o sistema usa `apk`, não `apt`. Para Debian no Linux Deploy, a configuração atual está errada.



a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux stop -u
:: Stopping extra/ssh ... done
Release resources ... done
Unmounting partitions:
/sys ... done
/proc ... done
/dev/shm ... done
/dev/pts ... done
/dev ... done
/ ... done
Disassociating loop device ... done
a21s /data/data/ru.meefik.linuxdeploy/files # umount /data/local/testlinux 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files # umount /data/local/linux 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files # losetup -d /dev/block/loop40 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files #



a21s /data/data/ru.meefik.linuxdeploy/files # find /data/data/ru.meefik.linuxdeploy -iname "*.tar*" -o -iname "*.tgz" -o -iname "*.txz"
/data/data/ru.meefik.linuxdeploy/files/include/bootstrap/centos/filesystem.tgz
/data/data/ru.meefik.linuxdeploy/files/include/bootstrap/fedora/filesystem.tgz
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux stop -u
:: Stopping extra/ssh ... done
Release resources ... done
Unmounting partitions:
/sys ... done
/proc ... done
/dev/shm ... done
/dev/pts ... done
/dev ... done
/ ... done
Disassociating loop device ... done
a21s /data/data/ru.meefik.linuxdeploy/files # umount /data/local/testlinux 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files # umount /data/local/linux 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files # losetup -d /dev/block/loop40 2>/dev/null
a21s /data/data/ru.meefik.linuxdeploy/files # rm -f /data/local/linux.img
a21s /data/data/ru.meefik.linuxdeploy/files # dd if=/dev/zero of=/data/local/linux.img bs=1M count=10240
10240+0 records in
10240+0 records out
10737418240 bytes (10 G) copied, 47.039 s, 218 M/s
a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -d -p linux deploy
## bootstrap/rootfs : do_install && do_configure
:: Installing bootstrap/rootfs ...
Checking installation path ... done
Making new disk image (10240 MB) ... done
Making file system (ext4) ... done
Checking file system ... done
Mounting the container:
/ ... done
/proc ... done
/sys ... done
/dev ... done
/dev/shm ... skip
/dev/pts ... done
## bootstrap/alpine : do_install && do_configure
:: Installing bootstrap/alpine ...
Retrieving rootfs archive ... done
## core/emulator : do_install && do_configure
## core/mnt : do_install && do_configure
:: Configuring core/mnt ...
## core/net : do_install && do_configure
:: Configuring core/net ...
Installing packages:
v3.23.4-346-gff2b7e080d6 [https://dl-cdn.alpinelinux.org/alpine/v3.23/main]
v3.23.4-347-gc34e61564a8 [https://dl-cdn.alpinelinux.org/alpine/v3.23/community]
OK: 27439 distinct packages available
(1/8) Installing libmd (1.1.0-r0)
(2/8) Installing libbsd (0.12.2-r0)
(3/8) Installing skalibs-libs (2.14.4.0-r0)
(4/8) Installing utmps-libs (0.1.3.1-r0)
(5/8) Installing linux-pam (1.7.1-r2)
(6/8) Installing shadow (4.18.0-r0)
(7/8) Installing sudo (1.9.17_p2-r0)
(8/8) Installing tzdata (2026b-r0)
Executing busybox-1.37.0-r30.trigger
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
## core/profile : do_install && do_configure
:: Configuring core/profile ...
usermod: no changes
## core/sudo : do_install && do_configure
:: Configuring core/sudo ...
## core/unchroot : do_install && do_configure
:: Configuring core/unchroot ...
## core : do_install && do_configure
## bootstrap : do_install && do_configure
## extra : do_install && do_configure
## extra/ssh : do_install && do_configure
:: Installing extra/ssh ...
v3.23.4-346-gff2b7e080d6 [https://dl-cdn.alpinelinux.org/alpine/v3.23/main]
v3.23.4-347-gc34e61564a8 [https://dl-cdn.alpinelinux.org/alpine/v3.23/community]
OK: 27439 distinct packages available
(1/3) Installing openssh-keygen (10.2_p1-r0)
(2/3) Installing openssh-server-common (10.2_p1-r0)
(3/3) Installing openssh-server (10.2_p1-r0)
Executing busybox-1.37.0-r30.trigger
OK: 19.0 MiB in 27 packages
:: Configuring extra/ssh ...
## init/run-parts : do_install && do_configure
## init : do_install && do_configure
a21s /data/data/ru.meefik.linuxdeploy/files #




a21s /data/data/ru.meefik.linuxdeploy/files # sh ./cli.sh -p linux status
Device: SM-A217M
Android: 16
Architecture: aarch64
Kernel: 4.19.325-gdf3478262680
Memory: 645/3708 MB
Swap: 423/2047 MB
SELinux: inactive
Loop devices: yes
Support binfmt_misc: no
Supported FS: cramfs erofs exfat ext2 ext3 ext4 f2fs fuseblk msdos ntfs sdfat vfat
Installed system: Alpine Linux v3.23
Status of components:
:: extra/ssh ... stopped
Mounted parts:
* /
* /proc
* /sys
* /dev
* /dev/shm
* /dev/pts



Agora funcionou. ✅

Ele instalou **Alpine Linux**, não Debian:

```text
## bootstrap/alpine
Retrieving rootfs archive ... done
Installing packages ... done
Installing openssh-server ... done
```

O container foi criado corretamente em:

```text
/data/local/linux.img
```

Agora rode:

```sh
sh ./cli.sh -p linux status
```

Depois inicie:

```sh
sh ./cli.sh -p linux start
```

Entre no shell do Linux:

```sh
sh ./cli.sh -p linux shell
```

Dentro do Alpine, teste:

```sh
cat /etc/os-release
apk update
apk add bash nano vim git build-base cmake python3
```

Para SSH, veja o IP do celular:

```sh
ip addr | grep wlan0 -A3
```

Do PC:

```sh
ssh android@IP_DO_CELULAR
```

Senha: a que aparece no perfil. No seu config estava:

```text
USER_PASSWORD="d1fb4774"
```

Resumo: **Linux Deploy está funcionando.** Você instalou Alpine ARM64 com SSH. Debian fica para depois, mudando `DISTRIB` no perfil.


