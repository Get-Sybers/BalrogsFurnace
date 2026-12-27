.PHONY: shell

shell: ## the gate of the shell scripts
	shfmt -d bin test
	shellcheck bin/hello test/hello.sh
	bats --recursive test
