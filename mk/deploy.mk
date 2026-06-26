# -----------------------------------------------------------------------------
# DEPLOY / CLEAN
# -----------------------------------------------------------------------------
deploy: deploy-1 deploy-2 deploy-3 deploy-4 deploy-5 deploy-6 deploy-7

deploy-1: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) onoff-screen
	sleep 1
	-$(MAKE) swipe-up
	sleep 1
	-$(MAKE) unlock
	sleep 1
	-$(MAKE) install-linux-deploy

deploy-2: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) all-apps
	sleep 1
	-$(MAKE) get-ui.log
	sleep 1
	-$(MAKE) select-exec-tap-linux-deploy

deploy-3: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) get-ui.log
	sleep 1
	-$(MAKE) select-exec-tap-permitir

deploy-4: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) upload-files-sdcard
	sleep 1
	-$(MAKE) configure
	sleep 1
	-$(MAKE) alpine-up

deploy-5: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) openssh
	sleep 1
	-$(MAKE) passwd
	sleep 1
	-$(MAKE) wheel
	sleep 1
	-$(MAKE) files

deploy-6: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) ssh-key-install

deploy-7: ## executa fluxo completo de provisionamento via deploy.sh
	$(call log,$@)
	-$(MAKE) apk
	sleep 1
	-$(MAKE) nginx
	sleep 1
	-$(MAKE) nginx-restart
	sleep 1
	-$(MAKE) nginx-status

alpine-up: ## monta Alpine se /data/local/linux.img existir; senão cria a imagem
	$(call log,$@)
	@if $(ADB_SHELL) "su -c 'test -f /data/local/linux.img'"; then \
		$(MAKE) mount; \
	else \
		$(MAKE) create_image; \
	fi
	@sleep 2
	@echo "sistema Alpine montado"

get-ui.log:
	$(call log,$@)
	@$(UIAUTOMATOR) dump /sdcard/ui.xml
	@$(ADB) pull /sdcard/ui.xml /tmp/ui.xml >/dev/null 2>&1
	@python3 ui-info.py > ui.log

select-exec-tap-linux-deploy: ui.log
	$(call log,$@)
	ADB_DEVICE=$(ADB_SELECTED_DEVICE) ./processa-taps.sh  < ui.log \
			   | grep -E 'Linux Deploy' \
			   | head -n 1 \
			   | tr -s ' ' \
			   |cut -d: -f2- \
			   | sh

select-exec-tap-permitir: ui.log
	$(call log,$@)
	ADB_DEVICE=$(ADB_SELECTED_DEVICE) ./processa-taps.sh  < ui.log \
			   | grep -E 'Permitir' \
			   | tail -n 1 \
			   | tr -s ' ' \
			   |cut -d: -f2- \
			   | sh


clean: ## desmonta, remove Linux Deploy e limpa arquivos temporários locais
	$(call log,$@)
	-$(MAKE) umount
	-$(MAKE) reset
	-$(MAKE) uninstall-linux-deploy
	-$(MAKE) home
	-$(MAKE) onoff-screen
	rm -f *.log screen.png


