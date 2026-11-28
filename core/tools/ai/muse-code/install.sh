#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/version"

LOG_FILE="$CORE_CACHE/install_ai.log"

# Muse Code (Meta) — the upstream musl binary hits SIGSYS on Android (seccomp
# blocks openat2). The patch: install the proot-wrapped Termux .deb from
# Twilight0/muse-code, which runs the real binary under proot syscall emulation.

_muse_code_dependencies() {
	command -v proot &>/dev/null && return 0
	yes | pkg install proot ca-certificates &>>"$LOG_FILE"
}

_install_muse_code() {
	loading "Installing Muse Code (proot patch)" _install_muse_code_impl
}

_install_muse_code_impl() {
	_muse_code_dependencies || return 1

	local deb="muse-code_1.4.14.r7309.1-1_termux_aarch64.deb"
	local url="https://github.com/Twilight0/muse-code/releases/latest/download/$deb"

	if ! wget -q -O "$TMPDIR/$deb" "$url" &>>"$LOG_FILE"; then
		log_error "Failed to download Muse Code .deb"
		return 1
	fi

	if ! apt install -y "$TMPDIR/$deb" &>>"$LOG_FILE"; then
		log_error "Failed to install Muse Code .deb"
		return 1
	fi

	command -v muse &>/dev/null || command -v muse-code &>/dev/null
}