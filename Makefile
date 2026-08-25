
install:HOOKS_DIR=$(shell pwd -P)
install: config-git-hooks
	$(info )
	$(info ----------------------------- Job done -----------------------------)
	$(info )
	$(info Add nocommit to any file in any repo and try to commit.)
	$(info It should fail BEFORE showing the editor for the commit msg.)
	$(info )
	$(info Also, see if everything is OK in your git global config:)
	git config --global --list

.PHONY=config-git-hooks
config-git-hooks:
	chmod +x pre-commit
	git config --global --replace-all core.hookspath $(HOOKS_DIR)

.PHONY=update
update:
	git fetch
	git pull --ff-only
	make post-update

# post-update exists so a new version can perform additional steps after the
# update.
.PHONY=post-update
post-update:
	$(info Update complete!)
