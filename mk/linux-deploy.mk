# -----------------------------------------------------------------------------
# LINUX DEPLOY -- instalação, ciclo de vida e provisionamento
#
# Cada target invoca um script expect correspondente (*.exp).
# Os scripts expect controlam o Linux Deploy via ADB e configuram
# o ambiente Alpine Linux dentro do chroot.
# -----------------------------------------------------------------------------

install-linux-deploy: ## instala o APK do Linux Deploy
	$(call log,$@)
	@$(ADB_INSTALL) linuxdeploy-2.6.0-259.apk

uninstall-linux-deploy: ## remove o Linux Deploy do dispositivo
	$(call log,$@)
	@$(ADB_UNINSTALL) ru.meefik.linuxdeploy

upload-files-sdcard: ## copia arquivos de configuração para o sdcard
	$(call log,$@)
	@$(ADB_PUSH) etc/* /sdcard/Download

# -----------------------------------------------------------------------------
# NGINX REMOTO -- controle do nginx via SSH no dispositivo
# -----------------------------------------------------------------------------

ssh-nginx-status: ## consulta status do nginx via SSH
	$(call log,$@)
	ssh $(HOST) 'cd ~/control/nginx; sudo make status'

ssh-nginx-restart: ## reinicia o nginx via SSH
	$(call log,$@)
	ssh $(HOST) 'cd ~/control/nginx; sudo make restart'

nginx-backend:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-error:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-log:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-start:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-stop:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-conf:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-git-http-backend:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-restart:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-status:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-test:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh

nginx-clean:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh

nginx-hard-restart:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-hard-reset:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh
nginx-fcgi-restart:
	$(call log,$@)
	@$(ADB_SHELL) < scripts/$@.sh

clean-download: ## remove todos os arquivos de /sdcard/Download no dispositivo
	$(call log,$@)
	$(ADB_SHELL)  shell rm -fr /sdcard/Download/*

clean-git: ## remove todos os repositórios git do Alpine via su
	$(call log,$@)
	$(ADB_SHELL) "su -c 'rm -rf /data/local/mnt/home/android/www/git/*'"

# -----------------------------------------------------------------------------
# LISTAGEM -- ls em pontos-chave do sistema de arquivos
# -----------------------------------------------------------------------------

.PHONY: ls
ls: ## lista /sdcard/Download e diretórios do Alpine via su
	$(call log,$@)
	$(ADB_SHELL) ls /sdcard/Download
	$(ADB_SHELL) "su -c 'ls -l /data/local/mnt/home/android'"
	$(ADB_SHELL) "su -c 'ls -l /data/local/mnt/home/android/www'"
	$(ADB_SHELL) "su -c 'ls -l /data/local/mnt/home/android/www/git'"


