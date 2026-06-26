# ----------------------------------------------------------------------------
# Manipulacao de user root, android:
# ----------------------------------------------------------------------------
user-root: ## shell interativo como root no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,exec $(CHROOT_SHELL) -i)

user-android: ## shell interativo como android no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,su android -s /bin/bash)

root-ps: ## roda ps como root no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,ps aux)

android-ps: ## roda ps como android no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,su android -s /bin/bash -c 'ps aux')

root-hello: ## roda ps como android no chroot
	$(call log,$@)
	@$(call ADB_CHROOT, /home/android/bin/hello.sh)

root-android16-diagnostico:; @eval "$$root_android16_diagnostico"
	$(call log,$@)

android-git: ## roda ps como android no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,su android -s /bin/bash -c '/home/android/bin/git.sh')

android-hello: ## roda ps como android no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,su android -s /bin/bash -c '/home/android/bin/hello.sh')

root-update: ## atualiza pacotes como root no chroot
	$(call log,$@)
	@$(call ADB_CHROOT,apk update)

android-home:
	$(call log,$@)
	@$(ADB) shell < scripts/android-home.sh

root-ip:
	$(call log,$@)
	@$(ADB) shell < scripts/root-ip.sh

root-extract-git:
	$(call log,$@)
	@$(ADB) shell < scripts/$@.sh

root-extract-local-sala-git:
	$(call log,$@)
	@$(ADB) shell < scripts/$@.sh

android-whoami:
	$(call log,$@)
	@$(ADB) shell < scripts/android-whoami.sh

