#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

install_continue() {
	loading "Installing Continue CLI (cn)" _install_continue_impl
}

_install_continue_impl() {
	command -v node &>/dev/null || yes | pkg install nodejs &>>"$LOG_FILE"
	npm install -g @continuedev/cli &>>"$LOG_FILE" || { log_error "Failed to install Continue"; return 1; }
	command -v cn &>/dev/null
}

uninstall_continue() {
	npm uninstall -g @continuedev/cli &>>"$LOG_FILE" || true
	return 0
}