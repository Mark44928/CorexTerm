#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"

LOG_FILE="$CORE_CACHE/install_ai.log"

# Aider on Termux: `pip install aider-chat` fails — tree-sitter/grpcio need a
# Rust toolchain and scipy tries to build. Community-verified path (aider #3913):
# install Rust + packaged deps, set CFLAGS, then pip --no-deps.

install_aider() {
	loading "Installing Aider (Rust + no-deps)" _install_aider_impl
}

_install_aider_impl() {
	if ! command -v pip &>/dev/null; then
		yes | pkg install python-pip &>>"$LOG_FILE" || return 1
	fi
	# Rust + packaged native deps (grpcio, psutil) so pip doesn't build them.
	yes | pkg install rust python-grpcio python-psutil &>>"$LOG_FILE" || return 1
	export CFLAGS="${CFLAGS:-} -Dindex=strchr"
	# Install aider without deps (deps that fail to build on Termux are handled above).
	if ! pip install --no-deps --upgrade aider-chat &>>"$LOG_FILE"; then
		log_error "Failed to install Aider (try proot-distro Debian for a full install)"
		return 1
	fi
	command -v aider &>/dev/null
}

uninstall_aider() {
	pip uninstall -y aider-chat &>>"$LOG_FILE" || true
	return 0
}