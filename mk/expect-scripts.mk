configure: ## envia arquivos de configuração para /sdcard/Download e executa configure.exp
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

mount: ## monta o sistema Alpine Linux via Linux Deploy
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

create_image: ## Cria nova imagem
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

reset: ## monta o sistema Alpine Linux via Linux Deploy
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

umount: ## desmonta o sistema Alpine Linux via Linux Deploy
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

status: ## consulta status do Linux Deploy (montado/desmontado/rodando)
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)
	grep -E '(USER_NAME|USER_PASSWORD)'  etc/linux.conf

start: ## inicia o container Alpine Linux Deploy
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

stop: ## para o container Alpine Linux Deploy
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

openssh: ## instala e configura OpenSSH dentro do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

apk: ## instala pacotes APK base dentro do Alpine (bash, curl, nginx ...)
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

nginx: ## configura e inicializa nginx dentro do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

files:## copia arquivos de configuração para o usuário android no Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

wheel: ## adiciona android ao grupo wheel e habilita sudo sem senha
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

sshkeygen: ## gera par de chaves SSH de host dentro do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

passwd: ## altera senha de root dentro do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)
	echo "ssh root@192.168.2.46 [OK]"

nginx-upload-files:
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

add-user-android: ## cria usuário android dentro do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

rm-user-android: ## remove usuário android do Alpine
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

upload-bin-files: upload-files-sdcard ## Upload bin files do user android
	$(call log,$@)
	@expect expect/$@.exp $(ADB_SELECTED_DEVICE)

