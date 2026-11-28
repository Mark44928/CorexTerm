#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

install_aider() {
	loading "Installing Aider" _install_aider_impl
}

_install_aider_impl() {
	command -v pip &>/dev/null || yes | pkg install python-pip &>>"$LOG_FILE"
	pip install --upgrade aider-chat &>>"$LOG_FILE" || { log_error "Failed to install Aider"; return 1; }
	command -v aider &>/dev/null
}

uninstall_aider() {
	pip uninstall -y aider-chat &>>"$LOG_FILE" || true
	return 0
}