PREFIX ?= /usr/local

.PHONY: install uninstall test lint
install:
	install -Dm755 bin/sysinfo $(PREFIX)/bin/sysinfo
uninstall:
	rm -f $(PREFIX)/bin/sysinfo
test:
	./tests/test.sh
lint:
	shellcheck bin/sysinfo install.sh tests/test.sh
