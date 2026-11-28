#!/data/data/com.termux/files/usr/bin/bash

BANNER_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
BANNER_FILE="$(cd "$BANNER_SCRIPT_DIR/../.." && pwd)/assets/banner/devcorex.txt"
BANNER_VERSION="$(grep "^CORE_VERSION=" "$BANNER_SCRIPT_DIR/env.sh" 2>/dev/null | cut -d'"' -f2)"

# ── Colors (self-contained for shell startup sourcing) ─────
DGREEN="\033[0;32m"
NC="\033[0m"
GRAY="\033[0;90m"
D_CYAN="\033[0;36m"

# ── Reusable tip function (matches log.sh style) ───────────
log_tip() {
	echo -e " ${D_CYAN}● Tip${NC} $*"
}

if [[ -f "$BANNER_FILE" ]]; then
	cat "$BANNER_FILE"
fi

if [[ -n "$BANNER_VERSION" ]]; then
	printf "\n"
	printf " ${GRAY}◆ CODEXTERM ${NC}v${DGREEN}%s${NC}  ${GRAY}— the dependency-free dev environment${NC}\n" "$BANNER_VERSION"
	printf "     ${NC}Run ${DGREEN}corex${NC} to get started${NC}\n"
fi

# ── Random Tip ──────────────────────────────────────────────

CORE_TIPS=(
	# ── Framework ─────────────────────────────────────────────
	"Keep CorexTerm updated: ${D_CYAN}corex update corex${NC}"
	"Check your version: ${D_CYAN}corex --version${NC}"
	"Enable debug logs: ${D_CYAN}export CORE_DEBUG=1${NC}"
	"Shell remembers your last directory — open Termux where you left off"
	"Open framework docs: ${D_CYAN}corex open core${NC}"
	"Visit DevCoreX website: ${D_CYAN}corex open devcorex${NC}"

	# ── Install / Update / Uninstall ─────────────────────────
	"Install everything at once: ${D_CYAN}corex install lang db dev npm${NC}"
	"Install only what you need: ${D_CYAN}corex install ai --opencode --ollama${NC}"
	"See what's installed: ${D_CYAN}corex list ai${NC} or ${D_CYAN}corex list dev${NC}"
	"Read tool docs: ${D_CYAN}corex show ai --opencode${NC}"
	"Update a specific tool: ${D_CYAN}corex update ai --opencode${NC}"
	"Update all AI tools: ${D_CYAN}corex update ai${NC}"
	"Update all databases: ${D_CYAN}corex update db${NC}"
	"Update ZSH plugins: ${D_CYAN}corex update shell${NC}"
	"Reinstall from scratch: ${D_CYAN}corex reinstall shell${NC}"
	"Reinstall specific tools: ${D_CYAN}corex reinstall ai --opencode --ollama${NC}"
	"Remove a module: ${D_CYAN}corex uninstall npm${NC}"
	"Remove specific tool: ${D_CYAN}corex uninstall ai --ollama${NC}"
	"Open tool docs in browser: ${D_CYAN}corex open ai${NC}"

	# ── Languages ────────────────────────────────────────────
	"Install all languages: ${D_CYAN}corex install lang${NC}"
	"Install Python: ${D_CYAN}corex install lang --python${NC}"
	"Install Rust: ${D_CYAN}corex install lang --rust${NC}"
	"Install Go: ${D_CYAN}corex install lang --golang${NC}"
	"Install Bun: ${D_CYAN}corex install lang --bun${NC}"
	"Install PHP: ${D_CYAN}corex install lang --php${NC}"
	"Install Perl: ${D_CYAN}corex install lang --perl${NC}"
	"Install C/C++: ${D_CYAN}corex install lang --clang${NC}"
	"Install Node.js LTS: ${D_CYAN}corex install lang --nodejs${NC}"

	# ── Databases ────────────────────────────────────────────
	"Install all databases: ${D_CYAN}corex install db${NC}"
	"Start PostgreSQL: ${D_CYAN}corex pg init${NC} then ${D_CYAN}corex pg start${NC}"
	"Open psql shell: ${D_CYAN}corex pg shell${NC}"
	"Create a database: ${D_CYAN}corex pg create mydb${NC}"
	"Check PG status: ${D_CYAN}corex pg status${NC}"
	"List all databases: ${D_CYAN}corex pg list${NC}"
	"Stop PostgreSQL: ${D_CYAN}corex pg stop${NC}"
	"Restart PostgreSQL: ${D_CYAN}corex pg restart${NC}"
	"Drop a database safely: ${D_CYAN}corex pg drop mydb${NC} (with confirmation)"
	"Install MariaDB: ${D_CYAN}corex install db --mariadb${NC}"
	"Install SQLite: ${D_CYAN}corex install db --sqlite${NC}"
	"Install MongoDB: ${D_CYAN}corex install db --mongodb${NC}"

	# ── AI Agents ────────────────────────────────────────────
	"Install all AI agents: ${D_CYAN}corex install ai${NC}"
	"Run Ollama locally on your phone: ${D_CYAN}corex install ai --ollama${NC}"
	"Install OpenCode: ${D_CYAN}corex install ai --opencode${NC}"
	"Install Qoder: ${D_CYAN}corex install ai --qoder${NC}"
	"Install Claude Code: ${D_CYAN}corex install ai --claude-code${NC}"
	"Install Codex CLI: ${D_CYAN}corex install ai --codex${NC}"
	"Install Gemini CLI: ${D_CYAN}corex install ai --gemini-cli${NC}"
	"Install MiMo Code: ${D_CYAN}corex install ai --mimocode${NC}"
	"Install Mistral Vibe: ${D_CYAN}corex install ai --mistral-vibe${NC}"
	"Install OpenClaude: ${D_CYAN}corex install ai --openclaude${NC}"
	"Install Pi agent: ${D_CYAN}corex install ai --pi${NC}"
	"Install Qwen Code: ${D_CYAN}corex install ai --qwen-code${NC}"
	"Install Hermes Agent: ${D_CYAN}corex install ai --hermes-agent${NC}"
	"Install Kimi Code: ${D_CYAN}corex install ai --kimi-code${NC}"
	"Install Gentle AI: ${D_CYAN}corex install ai --gentle-ai${NC}"
	"Install Engram memory: ${D_CYAN}corex install ai --engram${NC}"
	"Install CodeGraph: ${D_CYAN}corex install ai --codegraph${NC}"
	"Install GGA code review: ${D_CYAN}corex install ai --gga${NC}"
	"Install MiniMax CLI: ${D_CYAN}corex install ai --minimax-cli${NC}"
	"Install Command Code: ${D_CYAN}corex install ai --command-code${NC}"
	"Install Freebuff: ${D_CYAN}corex install ai --freebuff${NC}"
	"Install Kimchi: ${D_CYAN}corex install ai --kimchi${NC}"
	"Install KiloCode CLI: ${D_CYAN}corex install ai --kilocode-cli${NC}"
	"Install KeelCode: ${D_CYAN}corex install ai --keelcode${NC}"
	"Install Context7: ${D_CYAN}corex install ai --ctx7${NC}"
	"Install OpenSpec: ${D_CYAN}corex install ai --openspec${NC}"
	"Install Cline CLI: ${D_CYAN}corex install ai --cline${NC}"
	"Install AMP Code CLI: ${D_CYAN}corex install ai --ampcode${NC}"
	"Install Cursor CLI: ${D_CYAN}corex install ai --cursor-cli${NC}"
	"Install Oh-My-Pi: ${D_CYAN}corex install ai --oh-my-pi${NC}"
	"Install SuperCode CLI: ${D_CYAN}corex install ai --supercode${NC}"
	"Install Droid Factory: ${D_CYAN}corex install ai --droid-factory${NC}"
	"Install Hugging Face CLI: ${D_CYAN}corex install ai --hugging-face${NC}"
	"Install Cactus Engine CLI: ${D_CYAN}corex install ai --cactus${NC}"
	"Install Cactus Needle: ${D_CYAN}corex install ai --cactus-needle${NC}"
	"Install Walkie — P2P chat for AI agents: ${D_CYAN}corex install ai --walkie${NC}"

	# ── Agent ────────────────────────────────────────────────
	"Ask your local AI: ${D_CYAN}corex agent ask -p \"Explain rsync\"${NC}"
	"One-shot task agent: ${D_CYAN}corex agent run -p \"create a backup script\"${NC}"
	"Chat interactively: ${D_CYAN}corex agent ask${NC} or ${D_CYAN}corex agent run${NC}"
	"Attach a file to the prompt: type ${D_CYAN}@name${NC} in a message"
	"Run shell from the REPL: start with ${D_CYAN}!${NC} e.g. ${D_CYAN}!git status${NC}"
	"Auto-approve agent commands: ${D_CYAN}corex agent run -p \"...\" -y${NC}"
	"Plan before touching files: ${D_CYAN}corex agent run --plan${NC}"
	"Agent commands run only after your ${D_CYAN}y/N${NC} approval"
	"Switch modes in run: ${D_CYAN}/plan${NC} (read-only) and ${D_CYAN}/build${NC}"
	"Dictate with your voice: type ${D_CYAN}/voice${NC} in the agent REPL"
	"Check agent status: ${D_CYAN}corex agent status${NC}"

	# ── Editor ───────────────────────────────────────────────
	"Install Neovim + NvChad: ${D_CYAN}corex install editor${NC}"
	"Install just Neovim: ${D_CYAN}corex install editor --neovim${NC}"
	"Install NvChad config: ${D_CYAN}corex install editor --nvchad${NC}"

	# ── Dev Tools ────────────────────────────────────────────
	"Fuzzy search commands: ${D_CYAN}corex install dev --fzf${NC}"
	"Modern ls with icons: ${D_CYAN}corex install dev --lsd${NC}"
	"Syntax-highlighted cat: ${D_CYAN}corex install dev --bat${NC}"
	"GitHub CLI for PRs and issues: ${D_CYAN}corex install dev --gh${NC}"
	"Share your terminal instantly: ${D_CYAN}corex install dev --tmate${NC}"
	"Run Docker without root: ${D_CYAN}corex install dev --udocker${NC}"
	"Browse files in the terminal: ${D_CYAN}corex install dev --superfile${NC}"
	"Translate text from terminal: ${D_CYAN}corex install dev --translate${NC}"
	"Convert HTML to text: ${D_CYAN}corex install dev --html2text${NC}"
	"Format shell scripts: ${D_CYAN}corex install dev --shfmt${NC}"
	"Process JSON from CLI: ${D_CYAN}corex install dev --jq${NC}"
	"Image manipulation: ${D_CYAN}corex install dev --imagemagick${NC}"
	"Arbitrary precision calculator: ${D_CYAN}corex install dev --bc${NC}"
	"Recursive directory listing: ${D_CYAN}corex install dev --tree${NC}"
	"Build automation: ${D_CYAN}corex install dev --make${NC}"
	"Chroot alternative: ${D_CYAN}corex install dev --proot${NC}"
	"Cloudflare Tunnel: ${D_CYAN}corex install dev --cloudflared${NC}"

	# ── NPM Packages ─────────────────────────────────────────
	"Tunnel localhost to the web: ${D_CYAN}corex install npm --ngrok${NC}"
	"Deploy to Vercel from terminal: ${D_CYAN}corex install npm --vercel${NC}"
	"Format code with Prettier: ${D_CYAN}corex install npm --prettier${NC}"
	"TypeScript compiler: ${D_CYAN}corex install npm --typescript${NC}"
	"Live reload dev server: ${D_CYAN}corex install npm --live-server${NC}"
	"Expose localhost via tunnel: ${D_CYAN}corex install npm --localtunnel${NC}"
	"Markdown preview server: ${D_CYAN}corex install npm --markserv${NC}"
	"PostgreSQL query formatter: ${D_CYAN}corex install npm --psqlformat${NC}"
	"Find outdated npm packages: ${D_CYAN}corex install npm --ncu${NC}"
	"NestJS CLI: ${D_CYAN}corex install npm --nestjs${NC}"

	# ── Shell ────────────────────────────────────────────────
	"Install ZSH + plugins: ${D_CYAN}corex install shell${NC}"
	"Install Powerlevel10k theme: ${D_CYAN}corex install shell --powerlevel10k${NC}"
	"Get fuzzy tab completion: ${D_CYAN}corex install shell --fzf-tab${NC}"
	"Smart command suggestions: ${D_CYAN}corex install shell --you-should-use${NC}"
	"Auto-close brackets: ${D_CYAN}corex install shell --zsh-autopair${NC}"
	"Deferred plugin loading: ${D_CYAN}corex install shell --zsh-defer${NC}"
	"Smart autocompletion: ${D_CYAN}corex install shell --zsh-autosuggestions${NC}"
	"Syntax highlighting: ${D_CYAN}corex install shell --zsh-syntax-highlighting${NC}"
	"History substring search: ${D_CYAN}corex install shell --history-substring${NC}"
	"Additional completions: ${D_CYAN}corex install shell --zsh-completions${NC}"
	"Better npm completion: ${D_CYAN}corex install shell --better-npm${NC}"

	# ── UI ───────────────────────────────────────────────────
	"Customize Termux UI: ${D_CYAN}corex install ui${NC}"
	"Install Meslo Nerd Font: ${D_CYAN}corex install ui --font${NC}"
	"Configure cursor color: ${D_CYAN}corex install ui --cursor${NC}"
	"Setup extra keys bar: ${D_CYAN}corex install ui --extra-keys${NC}"
	"Install Core banner: ${D_CYAN}corex install ui --banner${NC}"

	# ── Automation ───────────────────────────────────────────
	"Run n8n automation: ${D_CYAN}corex install auto --n8n${NC}"
	"Install automation tools: ${D_CYAN}corex install auto${NC}"

	# ── Environment ──────────────────────────────────────────
	"Set API keys safely: ${D_CYAN}corex env set${NC} — input is hidden with ●●●"
	"List your env vars: ${D_CYAN}corex env ls${NC}"
	"Remove an env var: ${D_CYAN}corex env unset${NC}"

	# ── Brain ────────────────────────────────────────────────
	"Set up your second brain: ${D_CYAN}corex brain init${NC}"
	"Save memories: ${D_CYAN}corex brain save${NC}"
	"Search your brain: ${D_CYAN}corex brain search react${NC}"
	"List memories by category: ${D_CYAN}corex brain ls frontend${NC}"
	"Edit a memory directly: ${D_CYAN}corex brain edit slug-name${NC}"
	"Delete a memory: ${D_CYAN}corex brain delete${NC}"
	"View a memory: ${D_CYAN}corex brain show slug-name${NC}"
	"Visualize connections: ${D_CYAN}corex brain graph${NC}"
	"Create AI skill from memories: ${D_CYAN}corex brain skill${NC}"
	"Link memories together: ${D_CYAN}corex brain relate${NC}"
	"Sync brain to GitHub: ${D_CYAN}corex brain sync${NC}"
	"Reset your brain entirely: ${D_CYAN}corex brain reset${NC}"

	# ── Voice ────────────────────────────────────────────────
	"Voice-to-AI: ${D_CYAN}corex voice opencode${NC} — speak, edit, launch agent"
	"Quick voice output: ${D_CYAN}corex voice text${NC} — capture speech to stdout"
	"Use ${D_CYAN}corex voice !${NC} as a shortcut for ${D_CYAN}corex voice text${NC}"

	# ── Project Init ─────────────────────────────────────────
	"Init a Next.js project: ${D_CYAN}cd my-app && corex init next${NC}"
	"Init a React+Vite project: ${D_CYAN}cd my-app && corex init react${NC}"
	"Init an Express API: ${D_CYAN}cd api && corex init express${NC}"
	"Init a NestJS project: ${D_CYAN}cd backend && corex init nest${NC}"
)

_tip_index_file="${XDG_CACHE_HOME:-$HOME/.cache}/core-termux/.last_tip_index"

if [[ ${#CORE_TIPS[@]} -gt 0 ]]; then
	last_index=-1
	if [[ -f "$_tip_index_file" ]]; then
		last_index=$(cat "$_tip_index_file" 2>/dev/null || echo "-1")
	fi

	new_index=$last_index
	while [[ "$new_index" == "$last_index" ]]; do
		new_index=$(( RANDOM % ${#CORE_TIPS[@]} ))
	done

	echo "$new_index" >"$_tip_index_file"

	_tip="${CORE_TIPS[$new_index]:-}"
	if [[ -n "$_tip" ]]; then
		echo
		log_tip "$_tip"
	fi
fi
