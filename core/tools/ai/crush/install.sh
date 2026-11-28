#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

install_crush() {
	loading "Installing Crush" _install_crush_impl
}

_install_crush_impl() {
	command -v go &>/dev/null || yes | pkg install golang &>>"$LOG_FILE"
	export PATH="$HOME/go/bin:$PATH"
	go install github.com/charmbracelet/crush@latest &>>"$LOG_FILE" || { log_error "Failed to install Crush"; return 1; }
	command -v crush &>/dev/null || [ -x "$HOME/go/bin/crush" ]
}

uninstall_crush() {
	rm -f "$HOME/go/bin/crush" 2>/dev/null || true
	return 0
}