PREFIX ?= /usr
SYSCONFDIR ?= /etc
BINDIR ?= $(PREFIX)/bin
SYSTEMD_USER_UNIT_DIR ?= $(PREFIX)/lib/systemd/user
OPENRC_USER_DIR ?= $(SYSCONFDIR)/user
DESTDIR ?=

XDG_CONFIG_HOME ?= $(HOME)/.config
USER_BINDIR ?= $(HOME)/.local/bin
USER_OPENRC_DIR ?= $(XDG_CONFIG_HOME)/rc

.PHONY: help install-systemd uninstall-systemd \
        install-openrc uninstall-openrc \
        install-openrc-user uninstall-openrc-user

help:
	@echo "Available targets:"
	@echo "  install-openrc-user    Install OpenRC user service to ~/.config/rc and ~/.local/bin"
	@echo "  uninstall-openrc-user  Remove per-user OpenRC installation"
	@echo "  install-openrc         Install OpenRC user service system-wide (PREFIX=$(PREFIX), SYSCONFDIR=$(SYSCONFDIR))"
	@echo "  uninstall-openrc       Remove system-wide OpenRC installation"
	@echo "  install-systemd        Install systemd user units system-wide"
	@echo "  uninstall-systemd      Remove system-wide systemd user units"

install-systemd:
	install -Dm644 service/caelestia-wallpaper-rotator.service "$(DESTDIR)$(SYSTEMD_USER_UNIT_DIR)/caelestia-wallpaper-rotator.service"
	install -Dm644 service/caelestia-wallpaper-rotator.timer "$(DESTDIR)$(SYSTEMD_USER_UNIT_DIR)/caelestia-wallpaper-rotator.timer"

uninstall-systemd:
	rm -f "$(DESTDIR)$(SYSTEMD_USER_UNIT_DIR)/caelestia-wallpaper-rotator.service"
	rm -f "$(DESTDIR)$(SYSTEMD_USER_UNIT_DIR)/caelestia-wallpaper-rotator.timer"

install-openrc:
	install -Dm755 bin/caelestia-wallpaper-rotator "$(DESTDIR)$(BINDIR)/caelestia-wallpaper-rotator"
	install -Dm755 openrc/caelestia-wallpaper-rotator "$(DESTDIR)$(OPENRC_USER_DIR)/init.d/caelestia-wallpaper-rotator"
	install -Dm644 openrc/caelestia-wallpaper-rotator.confd "$(DESTDIR)$(OPENRC_USER_DIR)/conf.d/caelestia-wallpaper-rotator"

uninstall-openrc:
	rm -f "$(DESTDIR)$(BINDIR)/caelestia-wallpaper-rotator"
	rm -f "$(DESTDIR)$(OPENRC_USER_DIR)/init.d/caelestia-wallpaper-rotator"
	rm -f "$(DESTDIR)$(OPENRC_USER_DIR)/conf.d/caelestia-wallpaper-rotator"

install-openrc-user:
	install -Dm755 bin/caelestia-wallpaper-rotator "$(USER_BINDIR)/caelestia-wallpaper-rotator"
	install -Dm755 openrc/caelestia-wallpaper-rotator "$(USER_OPENRC_DIR)/init.d/caelestia-wallpaper-rotator"
	@if [ ! -e "$(USER_OPENRC_DIR)/conf.d/caelestia-wallpaper-rotator" ]; then \
		install -Dm644 openrc/caelestia-wallpaper-rotator.confd "$(USER_OPENRC_DIR)/conf.d/caelestia-wallpaper-rotator"; \
	else \
		echo "Keeping existing $(USER_OPENRC_DIR)/conf.d/caelestia-wallpaper-rotator"; \
	fi

uninstall-openrc-user:
	rm -f "$(USER_BINDIR)/caelestia-wallpaper-rotator"
	rm -f "$(USER_OPENRC_DIR)/init.d/caelestia-wallpaper-rotator"
	rm -f "$(USER_OPENRC_DIR)/conf.d/caelestia-wallpaper-rotator"
