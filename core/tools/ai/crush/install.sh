#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

# Crush (Charmbracelet) — the npm package (@charmland/crush) ships no Android
# archive and crashes on Termux (npm postinstall: "No archive available for
# android-arm64"). The supported path is the static Android arm64 tarball from
# the latest GitHub release, unpacked into ~/.local/bin.

_crush_dependencies() {
	command -v curl &>/dev/null && command -v tar &>/dev/null && return 0
	yes | pkg install curl tar &>>"$LOG_FILE"
}

_crush_latest_tarball_url() {
	curl -fsSL "https://api.github.com/repos/charmbracelet/crush/releases/latest" 2>>"$LOG_FILE" \
		| grep -oE 'https://[^"]*Android_arm64\.tar\.gz' | head -1
}

install_crush() {
	loading "Installing Crush (Android arm64 binary)" _install_crush_impl
}

_install_crush_impl() {
	if command -v crush &>/dev/null; then
		log_info "Crush is already installed"
		return 2
	fi

	_crush_dependencies || return 1

	local url
	url="$(_crush_latest_tarball_url)"
	if [ -z "$url" ]; then
		log_error "Could not resolve the latest Crush Android build"
		return 1
	fi

	local tarball="$TMPDIR/crush-android-arm64.tar.gz"
	if ! curl -fsSL -o "$tarball" "$url" &>>"$LOG_FILE"; then
		log_error "Failed to download Crush"
		return 1
	fi

	mkdir -p "$HOME/.local/bin"
	if ! tar -xzf "$tarball" -C "$HOME/.local/bin" &>>"$LOG_FILE"; then
		log_error "Failed to extract Crush"
		return 1
	fi
	chmod +x "$HOME/.local/bin/crush" 2>>"$LOG_FILE"

	command -v crush &>/dev/null || "$HOME/.local/bin/crush" --version &>>"$LOG_FILE"
}

uninstall_crush() {
	rm -f "$HOME/.local/bin/crush" &>>"$LOG_FILE" || true
	return 0
}