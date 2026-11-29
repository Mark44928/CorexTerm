#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/colors"

LOG_FILE="$CORE_CACHE/install_mark.log"

# Mark44928's fleet — clone the dependency-free tools for Termux + Linux.
# Clones each repo to $HOME/Mark44928 (or MARK_DIR). No builds, no installs —
# you run each tool from its clone. Python tools need only python3; C++ tools
# build with `make` inside their dir.

MARK_DIR="${MARK_DIR:-$HOME/Mark44928}"

MARK_REPOS=(
	"SnakTUI"
	"GrubBlastersHTML"
	"CalculaHTML"
	"Plusalator"
	"Pythonator"
	"Plusafetch"
	"Easy-Termux-Package-Manager"
	"NoNameOS"
	"Greenit"
	"Bluney"
	"Yellen"
	"FlufflessPrompt"
	"Weatui"
	"LinuBirth"
	"Solvamath"
	"android12-fastfetch"
	"debloat-android-tv"
	"Android9-audios"
	"Passagen"
)

install_mark() {
	separator
	box "Installing Mark44928's Fleet"
	separator
	echo

	log_info "Cloning the fleet into $MARK_DIR ..."
	mkdir -p "$MARK_DIR"

	local cloned=0 skipped=0 failed=0
	for repo in "${MARK_REPOS[@]}"; do
		if [ -d "$MARK_DIR/$repo/.git" ]; then
			log_info "  $repo — already present (skipped)"
			skipped=$((skipped + 1))
			continue
		fi
		if git clone -q "https://github.com/Mark44928/$repo.git" "$MARK_DIR/$repo" 2>>"$LOG_FILE"; then
			log_success "  $repo"
			cloned=$((cloned + 1))
		else
			log_error "  $repo — clone failed (see $LOG_FILE)"
			failed=$((failed + 1))
		fi
	done

	echo
	log_success "Fleet ready: $cloned cloned, $skipped present, $failed failed"
	echo
	separator_section "Run a tool"
	echo
	list_item "cd $MARK_DIR/<repo> && python3 -m <module>   (Python tools)"
	list_item "cd $MARK_DIR/<repo> && make && ./<bin>        (C++ tools)"
	list_item "Run: ${D_CYAN}corex fleet${D_NC} to see the catalogue"
	echo
}