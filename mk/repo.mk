# ----------------------------------------------------------------------------
# Manipulacao de repositório:
# ----------------------------------------------------------------------------
exemplo-escopo:; @eval "$$my_scope"
create-repo:; @ eval "$$mk_repo"
	#USO: make create-repo GRUPO=$(GRUPO) REPO=$(REPO)
	#EXEMPLO: bin/mk-repo $(GRUPO) $(REPO)
	#ARCHIVE: make archive_repo GRUPO=$(GRUPO) REPO=$(REPO)
archive-repo:; @ eval "$$git_bare_pack_to_sdcard"
	#USO: make archive-repo GRUPO=$(GRUPO) REPO=$(REPO)
	#EXEMPLO: /home/android/bin/git-bare-pack-to-sdcard.sh /home/android/www/git/$(GRUPO)/$(REPO).git
rm-archive-repo:; @ eval "$$rm_git_bare_pack_in_sdcard"
	#USO: make rm-archive-repo GRUPO=$(GRUPO) REPO=$(REPO)
	#EXEMPLO: rm -rf  /sdcard_externo/git/$(GRUPO)/$(REPO).git.*.tar.gz
ls-group:; @ eval "$$ls_git_bare_pack_in_sdcard"
	#USO: make ls-group GRUPO=$(GRUPO)
	#EXEMPLO: ls /sdcard_externo/git/$(GRUPO)/
archive-all:; @ eval "$$archive_git_bare_pack_to_sdcard"
	#USO: make archive_all

