#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/colors"

# Mark44928's fleet — the 27-repo family of mostly small tools for
# Termux + Linux; a few TUIs lean on FTXUI or Textual. A read-only
# catalogue; no installs, no side effects.
#
# Data: one record per repo, "group|name|description|demo", where demo is
# empty, "live" or "play". Every repo lives at github.com/Mark44928/<name>;
# repos with a demo are published as GitHub Pages at
# mark44928.github.io/<name>/. The 27th repo is the Mark44928 hub (profile)
# repo itself — it is the catalogue's home page, linked in the footer.
# Names/descriptions verified against ~/repos and the hub README; the few
# longest descriptions are trimmed so every rendered line fits 80 columns.

FLEET_HUB_URL="https://mark44928.github.io/Mark44928/"
FLEET_GITHUB_BASE="https://github.com/Mark44928"
FLEET_PAGES_BASE="https://mark44928.github.io"

FLEET_GROUPS=(
	"Games"
	"AI & chat"
	"Calculators"
	"Terminal tools"
	"Themes"
	"Android"
	"Web & media"
)

FLEET_REPOS=(
	"Games|SnakTUI|terminal Snake: power-ups, 14 themes|live"
	"Games|Solvamath|math puzzles: 8 families, modes, streaks|live"
	"Games|PlusaChess|terminal chess in C++17 + FTXUI|"
	"Games|GrubBlastersHTML|turn-based artillery, zero dependencies|play"
	"Games|LinuBirth|Linus birthday countdown, web + CLI|live"
	"Games|TuxMorph|living ASCII Tux: load, RAM, time|live"
	"AI & chat|OhMyTux|run a command, get roasted for it|live"
	"AI & chat|OneShotAITux|one-shot keyless chat: Tux answers only|live"
	"AI & chat|KeylessChat|AI chat with no login; free models or key|live"
	"Calculators|Plusalator|Qalculate-style REPL, C++17, single binary|"
	"Calculators|Pythonator|pure-stdlib Python calculator; no eval()|"
	"Calculators|CalculaHTML|calculator PWA in a single HTML file|live"
	"Terminal tools|Plusafetch|modular C++23 system fetch for Termux|"
	"Terminal tools|Weatui|weather TUI on Open-Meteo: cities, 7-day|"
	"Terminal tools|Passagen|password generator: passwords + xkcd|live"
	"Terminal tools|NoNameOS|a mini OS in your terminal: shell, games|"
	"Terminal tools|core-termux|this repo - modular dev environment (corex)|"
	"Themes|Greenit|green color scheme: Vim, Neovim, Emacs, Zsh|"
	"Themes|Bluney|blue color scheme for the same crowd|"
	"Themes|Yellen|yellow color scheme for the same crowd|"
	"Themes|FlufflessPrompt|quiet Oh My Zsh theme: git state, clock|"
	"Android|Easy-Termux-Package-Manager|single-file bash package manager|"
	"Android|android12-fastfetch|fastfetch config tuned for Android 12 + X11|"
	"Android|Android9-audios|217 Android 9 ringtones, alarms, UI sounds|"
	"Android|debloat-android-tv|anti-bloatware list for Android TV boxes|"
	"Web & media|M3UonWeb|play M3U/M3U8 in the browser; offline PWA|live"
)

_fleet_demo_suffix() {
	case "$1" in
	live) printf " %s· live%s" "$GRAY" "$D_NC" ;;
	play) printf " %s· play%s" "$GRAY" "$D_NC" ;;
	esac
}

_fleet_render() {
	local group record group_name name desc demo
	for group in "${FLEET_GROUPS[@]}"; do
		echo
		separator_section "$group"
		for record in "${FLEET_REPOS[@]}"; do
			IFS='|' read -r group_name name desc demo <<<"$record"
			[[ "$group_name" == "$group" ]] || continue
			printf "    ${D_CYAN}%-27s${D_NC} %s\n" "$name" "$desc$(_fleet_demo_suffix "$demo")"
		done
	done
}

_fleet_json() {
	local first=1 record group_name name desc demo url live_url
	printf '['
	for record in "${FLEET_REPOS[@]}"; do
		IFS='|' read -r group_name name desc demo <<<"$record"
		url="$FLEET_GITHUB_BASE/$name"
		live_url=""
		[[ -n "$demo" ]] && live_url="$FLEET_PAGES_BASE/$name/"
		[[ $first -eq 1 ]] || printf ','
		first=0
		printf '\n  {"group": "%s", "name": "%s", "url": "%s", "demo": "%s", "live_url": "%s", "description": "%s"}' \
			"$group_name" "$name" "$url" "$demo" "$live_url" "$desc"
	done
	printf '\n]\n'
}

_fleet_help() {
	echo
	box "corex fleet"
	echo
	log_info "Catalogue the Mark44928 fleet — the 27-repo family of"
	log_info "mostly small tools for Termux + Linux; a few TUIs lean on FTXUI or Textual."
	echo
	separator_section "Usage"
	echo
	printf "    ${D_CYAN}%-20s${D_NC} %s\n" "corex fleet" "Show the catalogue (default)"
	printf "    ${D_CYAN}%-20s${D_NC} %s\n" "corex fleet --json" "Machine-readable JSON catalogue"
	printf "    ${D_CYAN}%-20s${D_NC} %s\n" "corex fleet --help" "Show this help"
	echo
	separator_section "Related"
	echo
	printf "    ${D_GREEN}%-20s${D_NC} %s\n" "corex install mark" "Clone the family into \$HOME/Mark44928"
	printf "    ${D_GREEN}%-20s${D_NC} %s\n" "corex update mark" "git pull every cloned fleet repo"
	echo
}

fleet_main() {
	case "${1:-}" in
	--json)
		_fleet_json
		return 0
		;;
	-h | --help)
		_fleet_help
		return 0
		;;
	"") ;;
	*)
		log_warn "Unknown option: $1"
		_fleet_help
		return 1
		;;
	esac

	echo
	box "🐧 Mark44928's Fleet · 27-repo family"
	echo
	log_info "Termux + Linux · MIT · zero bloat"
	log_info "26 repos catalogued below + the Mark44928 hub (profile) repo"
	echo
	_fleet_render
	echo
	separator_section "Links"
	echo
	log_info "Source: $FLEET_GITHUB_BASE/<repo>"
	log_info "Hub:    $FLEET_HUB_URL"
	echo
	list_item "· live / · play = published web demo (GitHub Pages)"
	list_item "Run: ${D_CYAN}corex fleet --json${D_NC} for machine-readable output"
	list_item "Run: ${D_CYAN}corex install mark${D_NC} to clone the whole family"
	echo
}