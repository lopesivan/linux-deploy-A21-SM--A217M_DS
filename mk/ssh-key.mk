ssh-key-clean: ## remove entrada antiga do host em known_hosts
	@echo "removendo entrada antiga de $(SSH_HOST) em $(KNOWN_HOSTS)"
	@ssh-keygen -f "$(KNOWN_HOSTS)" -R "$(SSH_HOST)" >/dev/null 2>&1 || true

ssh-key-install: ssh-key-clean ## instala chave SSH pública no Android/Linux Deploy
	@test -f "$(PUBKEY)" || { echo "arquivo não encontrado: $(PUBKEY)"; exit 1; }
	@echo "copiando $(PUBKEY) -> $(SSH_HOST):~/.ssh/authorized_keys"
	@sshpass -p "$(SSH_PASS)" \
		ssh -o StrictHostKeyChecking=accept-new "$(SSH_HOST)" \
		"mkdir -p ~/.ssh && \
		 chmod 700 ~/.ssh && \
		 cat >> ~/.ssh/authorized_keys && \
		 chmod 600 ~/.ssh/authorized_keys" \
		< "$(PUBKEY)"
	@echo "chave SSH instalada — próximos acessos sem senha"

