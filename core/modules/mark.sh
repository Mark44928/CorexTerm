#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/colors"

LOG_FILE="$CORE_CACHE/install_mark.log"

# Mark44928's fleet — clone the mostly small tools for Termux + Linux;
# a few TUIs lean on FTXUI or Textual.
# Clones each repo to $HOME/Mark44928 (or MARK_DIR). No builds, no installs —
# you run each tool from its clone. Python tools need only python3; C++ tools
# build with `make` inside their dir.
#
# This is the fleet minus CorexTerm itself (this repo) — the 25 sibling tools
# from the 27-repo family. The Mark44928 hub is the catalogue's home page
# (see `corex fleet`), not a tool to clone.

MARK_DIR="${MARK_DIR:-$HOME/Mark44928}"

MARK_REPOS=(
	# Games
	"SnakTUI"
	"Solvamath"
	"PlusaChess"
	"GrubBlastersHTML"
	"LinuBirth"
	"TuxMorph"
	# AI & chat
	"OhMyTux"
	"OneShotAITux"
	"KeylessChat"
	# Calculators
	"Plusalator"
	"Pythonator"
	"CalculaHTML"
	# Terminal tools
	"Plusafetch"
	"Weatui"
	"Passagen"
	"NoNameOS"
	# Themes
	"Greenit"
	"Bluney"
	"Yellen"
	"FlufflessPrompt"
	# Android
	"Easy-Termux-Package-Manager"
	"android12-fastfetch"
	"Android9-audios"
	"debloat-android-tv"
	# Web & media
	"M3UonWeb"
)

install_mark() {
	separator
	box "Installing Mark44928's Fleet"
	separator
	echo

	log_info "Cloning the ${#MARK_REPOS[@]} sibling tools into $MARK_DIR ..."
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

update_mark() {
	separator
	box "Updating Mark44928's Fleet"
	separator
	echo

	if [ ! -d "$MARK_DIR" ]; then
		log_error "Nothing to update: $MARK_DIR does not exist"
		echo "Run 'corex install mark' first"
		return 1
	fi

	log_info "Pulling the fleet in $MARK_DIR ..."

	local repo updated=0 missing=0 failed=0
	for repo in "${MARK_REPOS[@]}"; do
		if [ ! -d "$MARK_DIR/$repo/.git" ]; then
			log_info "  $repo — not cloned (skipped)"
			missing=$((missing + 1))
			continue
		fi
		if git -C "$MARK_DIR/$repo" pull --ff-only >>"$LOG_FILE" 2>&1; then
			log_success "  $repo"
			updated=$((updated + 1))
		else
			log_error "  $repo — pull failed (see $LOG_FILE)"
			failed=$((failed + 1))
		fi
	done

	echo
	log_success "Fleet updated: $updated pulled, $missing missing, $failed failed"
	echo
	list_item "Run: ${D_CYAN}corex fleet${D_NC} to see the catalogue"
	echo
}