#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

# Crush (Charmbracelet) — install via npm (@charmland/crush). Lighter than
# `go install` (no Go toolchain needed; just Node). The npm package downloads
# the prebuilt binary on postinstall.

install_crush() {
	loading "Installing Crush (npm)" _install_crush_impl
}

_install_crush_impl() {
	if ! command -v node &>/dev/null; then
		yes | pkg install nodejs &>>"$LOG_FILE" || return 1
	fi
	if ! npm install -g @charmland/crush &>>"$LOG_FILE"; then
		log_error "Failed to install Crush"
		return 1
	fi
	command -v crush &>/dev/null
}

uninstall_crush() {
	npm uninstall -g @charmland/crush &>>"$LOG_FILE" || true
	return 0
}