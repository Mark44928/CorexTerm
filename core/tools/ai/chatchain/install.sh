#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/version"
import "@/utils/uninstall"

LOG_FILE="$CORE_CACHE/install_ai.log"

# ChatChain (joyqi/chatchain) — a lightweight Go AI chat CLI (OpenAI, Anthropic,
# Gemini, Vertex). Installed via `go install`; the binary lands in ~/go/bin.

_chatchain_dependencies() {
	command -v go &>/dev/null && return 0
	yes | pkg install golang &>>"$LOG_FILE"
}

install_chatchain() {
	loading "Installing ChatChain" _install_chatchain_impl
}

_install_chatchain_impl() {
	_chatchain_dependencies || return 1
	export PATH="$HOME/go/bin:$PATH"
	if ! go install github.com/joyqi/chatchain@latest &>>"$LOG_FILE"; then
		log_error "Failed to install ChatChain"
		return 1
	fi
	command -v chatchain &>/dev/null || [ -x "$HOME/go/bin/chatchain" ]
}

uninstall_chatchain() {
	rm -f "$HOME/go/bin/chatchain" 2>/dev/null || true
	return 0
}