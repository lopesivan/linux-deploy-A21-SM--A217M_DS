GRUPO ?= local-sala
REPO  ?= teste

# ----------------------------------------------------------------------------
# my_scope
# ----------------------------------------------------------------------------
define my_scope
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe
#make -C /home/android/control/nginx status

su android -s /bin/bash -c '
echo ======== USER=$$USER ========;
cd;
pwd
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe;
#make -C /home/android/control/nginx status
'

echo ======== USER=$$USER ========
pwd
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe;

EOF
endef
export my_scope



# ----------------------------------------------------------------------------
# mk_repo
# ----------------------------------------------------------------------------
define mk_repo
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe

su android -s /bin/bash -c '
echo ======== USER=$$USER ========;
cd;
pwd
ls bin/;
bin/mk-repo $(GRUPO) $(REPO);
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe;
'

echo ======== USER=$$USER ========
pwd
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe;

EOF
endef
export mk_repo

# ----------------------------------------------------------------------------
# git_bare_pack_to_sdcard
# ----------------------------------------------------------------------------
define git_bare_pack_to_sdcard
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe
TARGET=$(GRUPO)/$(REPO)
/home/android/bin/git-bare-pack-to-sdcard.sh  /home/android/www/git/$${TARGET}.git
EOF
endef
export git_bare_pack_to_sdcard

# ----------------------------------------------------------------------------
# rm_git_bare_pack_in_sdcard
# ----------------------------------------------------------------------------
define rm_git_bare_pack_in_sdcard
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe
TARGET=$(GRUPO)/$(REPO)
echo BEFORE:
ls /sdcard_externo/git/$${TARGET}.*.tar.gz
rm -rf  /sdcard_externo/git/$${TARGET}.*.tar.gz
echo AFTER:
ls /sdcard_externo/git/$${TARGET}.*.tar.gz
EOF
endef
export rm_git_bare_pack_in_sdcard



# ----------------------------------------------------------------------------
# ls_git_bare_pack_in_sdcard
# ----------------------------------------------------------------------------
define ls_git_bare_pack_in_sdcard
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe
TARGET=$(GRUPO)
ls  /sdcard_externo/git/$${TARGET}
EOF
endef
export ls_git_bare_pack_in_sdcard



# ----------------------------------------------------------------------------
# archive_git_bare_pack_to_sdcard
# ----------------------------------------------------------------------------
define archive_git_bare_pack_to_sdcard
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe

su
chroot /data/local/mnt /bin/ash
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:$$PATH
export TMPDIR=/tmp
echo ======== USER=$$USER ========
pwd
_d=/home;
test ! -d /home && echo $$_d nao Existe || echo $$_d  Existe
find /home/android/www/git -type d -name \*.git |
while read TARGET; do
	/home/android/bin/git-bare-pack-to-sdcard.sh  $${TARGET}
	sleep 1
done
EOF
endef
export archive_git_bare_pack_to_sdcard


# ----------------------------------------------------------------------------
# root_android16_diagnostico
# ----------------------------------------------------------------------------
define root_android16_diagnostico
$(ADB_SHELL) <<'EOF'
echo ======== USER=$$USER ========
pwd
_d=/home
test ! -d /home && echo $$_d nao Existe || echo $$_d Existe
su
cd /data/local/mnt
/data/local/mnt/home/android/bin/android16_diagnostico.sh
EOF
endef
export root_android16_diagnostico

