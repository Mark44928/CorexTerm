#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/version"
import "@/utils/uninstall"

LOG_FILE="$CORE_CACHE/install_ai.log"

# Muse Code (Meta) — the upstream musl binary hits SIGSYS on Android (seccomp
# blocks openat2). The patch: install the proot-wrapped Termux .deb from
# Twilight0/muse-code, which runs the real binary under proot syscall emulation.
# The .deb URL is resolved dynamically from the latest GitHub release.

_muse_code_dependencies() {
	command -v proot &>/dev/null && return 0
	yes | pkg install proot ca-certificates &>>"$LOG_FILE"
}

_muse_code_latest_deb_url() {
	wget -qO- "https://api.github.com/repos/Twilight0/muse-code/releases/latest" 2>>"$LOG_FILE" \
		| grep -oE 'https://[^"]*termux[^"]*\.deb' | head -1
}

# Public entry point (callers: tools/ai/all.sh and `corex install ai --muse-code`
# dispatch on the conventional install_<tool> name).
install_muse_code() {
	loading "Installing Muse Code (proot patch)" _install_muse_code_impl
}

_install_muse_code_impl() {
	_muse_code_dependencies || return 1

	local url
	url="$(_muse_code_latest_deb_url)"
	if [ -z "$url" ]; then
		log_error "Could not resolve the latest Muse Code .deb"
		return 1
	fi

	local deb="$TMPDIR/muse-code.deb"
	if ! wget -q -O "$deb" "$url" &>>"$LOG_FILE"; then
		log_error "Failed to download Muse Code .deb"
		return 1
	fi

	if ! apt install -y "$deb" &>>"$LOG_FILE"; then
		log_error "Failed to install Muse Code .deb"
		return 1
	fi

	command -v muse &>/dev/null || command -v muse-code &>/dev/null
}

uninstall_muse_code() {
	if command -v muse &>/dev/null || command -v muse-code &>/dev/null; then
		yes | apt remove muse-code &>>"$LOG_FILE" || true
	fi
	return 0
}