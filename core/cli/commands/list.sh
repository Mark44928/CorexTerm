#!/data/data/com.termux/files/usr/bin/bash

import "@/utils/log"
import "@/utils/colors"

list_main() {

  if [[ $# -eq 0 ]]; then
    echo
    box "Core List"
    echo
    log_info "Usage: corex list <target>"
    echo
    log_info "Available targets:"
    echo
    list_item "lang       - List language packages"
    list_item "db         - List database packages"
    list_item "ai         - List AI tools"
    list_item "editor     - List code editor components"
    list_item "dev        - List development tools"
    list_item "npm        - List Node.js global modules"
    list_item "shell      - List ZSH plugins"
    list_item "ui         - List Termux UI components"
    list_item "auto       - List automation tools"
    echo
    return
  fi

  for arg in "$@"; do
    case "$arg" in
    lang)
      _list_lang
      ;;
    db)
      _list_db
      ;;
    ai)
      _list_ai
      ;;
    editor)
      _list_editor
      ;;
    dev)
      _list_dev
      ;;
    npm)
      _list_npm
      ;;
    shell)
      _list_shell
      ;;
    ui)
      _list_ui
      ;;
    auto)
      _list_auto
      ;;
    *)
      log_warn "Unknown list target: $arg"
      echo "Run 'corex list' to see available targets"
      ;;
    esac
  done
}

# ===== LIST LANGUAGE =====
_list_lang() {
  echo
  box "Language Packages"
  echo
  log_info "Available packages and install commands:"
  echo

  table_start "Package" "Install Flag" "Status"
  table_row "Node.js LTS" "--nodejs" "$(_check_pkg "nodejs-lts")"
  table_row "Python" "--python" "$(_check_pkg "python")"
  table_row "Perl" "--perl" "$(_check_pkg "perl")"
  table_row "PHP" "--php" "$(_check_pkg "php")"
  table_row "Rust" "--rust" "$(_check_pkg "rust")"
  table_row "C/C++ (clang)" "--clang" "$(_check_pkg "clang")"
  table_row "Go (golang)" "--golang" "$(_check_pkg "golang")"
  table_row "Bun (JS runtime)" "--bun" "$(_check_cmd "bun")"
  table_row "Ruby" "--ruby" "$(_check_pkg "ruby")"
  table_row "LuaJIT" "--luajit" "$(_check_pkg "luajit")"
  table_row "Nim" "--nim" "$(_check_pkg "nim")"
  table_row "Zig" "--zig" "$(_check_pkg "zig")"
  table_row "Dart" "--dart" "$(_check_pkg "dart")"
  table_row "GHC" "--ghc" "$(_check_pkg "ghc")"
  table_row "Java (OpenJDK 17)" "--openjdk-17" "$(_check_pkg "openjdk-17")"
  table_row "Lua" "--lua51" "$(_check_pkg "lua51")"
  table_row "OCaml" "--ocaml" "$(_check_pkg "ocaml")"
  table_row "Elixir" "--elixir" "$(_check_pkg "elixir")"
  table_row "Erlang" "--erlang" "$(_check_pkg "erlang")"
  table_row "Scala" "--scala" "$(_check_pkg "scala")"
  table_row "Kotlin" "--kotlin" "$(_check_pkg "kotlin")"
  table_row "Racket" "--racket" "$(_check_pkg "racket")"
  table_row "Groovy" "--groovy" "$(_check_pkg "groovy")"
  table_row "D (LDC)" "--ldc" "$(_check_pkg "ldc")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install lang --nodejs --python${NC}"
  log_info "Install all: ${D_CYAN}corex install lang${NC}"
  echo
}

# ===== LIST DB =====
_list_db() {
  echo
  box "Database Packages"
  echo
  log_info "Available packages and install commands:"
  echo

  table_start "Database" "Install Flag" "Status"
  table_row "PostgreSQL" "--postgresql" "$(_check_pkg "postgresql")"
  table_row "MariaDB" "--mariadb" "$(_check_pkg "mariadb")"
  table_row "SQLite" "--sqlite" "$(_check_pkg "sqlite")"
  table_row "Redis" "--redis" "$(_check_pkg "redis")"
  table_row "pgcli" "--pgcli" "$(_check_pkg "pgcli")"
  table_row "mycli" "--mycli" "$(_check_pkg "mycli")"
  table_row "litecli" "--litecli" "$(_check_pkg "litecli")"
  table_row "iredis" "--iredis" "$(_check_pkg "iredis")"
  table_row "mongosh" "--mongosh" "$(_check_pkg "mongosh")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install db --postgresql --sqlite${NC}"
  log_info "Install all: ${D_CYAN}corex install db${NC}"
  echo
}

# ===== LIST AI =====
_list_ai() {
  echo
  box "AI Tools"
  echo
  log_info "Available AI tools and install commands:"
  echo

  table_start "Tool" "Install Flag" "Command" "Status"
  table_row "Qwen Code" "--qwen-code" "qwen" "$(_check_cmd "qwen")"
  table_row "Gemini CLI" "--gemini-cli" "gemini" "$(_check_cmd "gemini")"
  table_row "Claude Code" "--claude-code" "claude" "$(_check_cmd "claude")"
  table_row "Mistral Vibe" "--mistral-vibe" "vibe" "$(_check_cmd "vibe")"
  table_row "OpenClaude" "--openclaude" "openclaude" "$(_check_cmd "openclaude")"
  table_row "OpenClaw" "--openclaw" "openclaw" "$(_check_cmd "openclaw")"
  table_row "Ollama" "--ollama" "ollama" "$(_check_pkg "ollama")"
  table_row "Codex CLI" "--codex" "codex" "$(_check_cmd "codex")"
  table_row "OpenCode" "--opencode" "opencode" "$(_check_cmd "opencode")"
  table_row "Chatchain" "--chatchain" "chatchain" "$(_check_cmd "chatchain")"
  table_row "Continue" "--continue" "cn" "$(_check_cmd "cn")"
  table_row "Qoder CLI" "--qoder" "qodercli" "$(_check_cmd "qodercli")"
  table_row "KiloCode CLI" "--kilocode-cli" "kilo" "$(_check_cmd "kilo")"
  table_row "Cactus Needle" "--cactus-needle" "needle" "$(_check_cmd "needle")"
  table_row "Cactus Engine CLI" "--cactus" "cactus" "$(_check_cmd "cactus")"
  table_row "Crush" "--crush" "crush" "$(_check_cmd "crush")"
  table_row "KeelCode" "--keelcode" "keelcode" "$(_check_cmd "keelcode")"
  table_row "Cursor CLI" "--cursor-cli" "cursor" "$(_check_cmd "cursor")"
  table_row "Kimchi" "--kimchi" "kimchi" "$(_check_cmd "kimchi")"
  table_row "Muse Code" "--muse-code" "muse" "$(_check_cmd "muse")"
  table_row "MiMoCode" "--mimocode" "mimo" "$(_check_cmd "mimo")"
  table_row "Engram" "--engram" "engram" "$(_check_cmd "engram")"
  table_row "CodeGraph" "--codegraph" "codegraph" "$(_check_cmd "codegraph")"
  table_row "Pi Coding Agent" "--pi" "pi" "$(_check_cmd "pi")"
  table_row "Oh-My-Pi" "--oh-my-pi" "omp" "$(_check_cmd "omp")"
  table_row "Antigravity CLI" "--antigravity-cli" "agy" "$(_check_cmd "agy")"
  table_row "Minimax CLI" "--minimax-cli" "mmx" "$(_check_cmd "mmx")"
  table_row "Gentle AI" "--gentle-ai" "gentle-ai" "$(_check_cmd "gentle-ai")"
  table_row "Gentleman Guardian Angel" "--gga" "gga" "$(_check_cmd "gga")"
  table_row "Hermes Agent" "--hermes-agent" "hermes" "$(_check_cmd "hermes")"
  table_row "Kimi Code" "--kimi-code" "kimi" "$(_check_cmd "kimi")"
  table_row "Command Code" "--command-code" "cmdc" "$(_check_cmd "command-code")"
  table_row "Freebuff" "--freebuff" "freebuff" "$(_check_cmd "freebuff")"
  table_row "Context7" "--ctx7" "ctx7" "$(_check_cmd "ctx7")"
  table_row "OpenSpec" "--openspec" "openspec" "$(_check_cmd "openspec")"
  table_row "SuperCode CLI" "--supercode" "supercode" "$(_check_cmd "supercode")"
  table_row "Cline CLI" "--cline" "cline" "$(_check_cmd "cline")"
  table_row "AMP Code CLI" "--ampcode" "amp" "$(_check_cmd "amp")"
  table_row "Droid Factory" "--droid-factory" "droid" "$(_check_cmd "droid")"
  table_row "Hugging Face CLI" "--hugging-face" "hf" "$(_check_cmd "hf")"
  table_row "Goose" "--goose" "goose" "$(_check_cmd "goose")"
  table_row "Walkie" "--walkie" "walkie" "$(_check_cmd "walkie")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install ai --opencode --engram${NC}"
  log_info "Install all: ${D_CYAN}corex install ai${NC}"
  echo
}

# ===== LIST EDITOR =====
_list_editor() {
  echo
  box "Code Editor"
  echo
  log_info "Available components and install commands:"
  echo

  table_start "Component" "Install Flag" "Status"
  table_row "Neovim" "--neovim" "$(_check_pkg "neovim")"
  table_row "NvChad Config" "--nvchad" "$(_check_dir "$HOME/.config/nvim")"
  table_row "Helix" "--helix" "$(_check_pkg "helix")"
  table_row "micro" "--micro" "$(_check_pkg "micro")"
  table_row "Vim" "--vim" "$(_check_pkg "vim")"
  table_row "Nano" "--nano" "$(_check_pkg "nano")"
  table_row "Emacs" "--emacs" "$(_check_pkg "emacs")"
  table_row "Joe" "--joe" "$(_check_pkg "joe")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install editor --neovim${NC}"
  log_info "Install all: ${D_CYAN}corex install editor${NC}"
  echo
}

# ===== LIST TOOLS =====
_list_dev() {
  echo
  box "Development Tools"
  echo
  log_info "Available tools and install commands:"
  echo

  table_start "Tool" "Install Flag" "Status"
  table_row "GitHub CLI" "--gh" "$(_check_pkg "gh")"
  table_row "Wget" "--wget" "$(_check_pkg "wget")"
  table_row "Curl" "--curl" "$(_check_pkg "curl")"
  table_row "LSD" "--lsd" "$(_check_pkg "lsd")"
  table_row "Bat" "--bat" "$(_check_pkg "bat")"
  table_row "Proot" "--proot" "$(_check_pkg "proot")"
  table_row "Ncurses Utils" "--ncurses" "$(_check_pkg "ncurses-utils")"
  table_row "Tmux" "--tmux" "$(_check_pkg "tmux")"
  table_row "OpenSSH" "--openssh" "$(_check_pkg "openssh")"
  table_row "Cloudflared" "--cloudflared" "$(_check_pkg "cloudflared")"
  table_row "Translate Shell" "--translate" "$(_check_pkg "translate-shell")"
  table_row "html2text" "--html2text" "$(_check_pkg "html2text")"
  table_row "jq" "--jq" "$(_check_pkg "jq")"
  table_row "bc" "--bc" "$(_check_pkg "bc")"
  table_row "Tree" "--tree" "$(_check_pkg "tree")"
  table_row "Fzf" "--fzf" "$(_check_pkg "fzf")"
  table_row "ImageMagick" "--imagemagick" "$(_check_pkg "imagemagick")"
  table_row "Shfmt" "--shfmt" "$(_check_pkg "shfmt")"
  table_row "Make" "--make" "$(_check_pkg "make")"
  table_row "Udocker" "--udocker" "$(_check_pkg "udocker")"
  table_row "SuperFile" "--superfile" "$(_check_cmd "spf")"
  table_row "Ripgrep" "--ripgrep" "$(_check_pkg "ripgrep")"
  table_row "fd" "--fd" "$(_check_pkg "fd")"
  table_row "htop" "--htop" "$(_check_pkg "htop")"
  table_row "gdu" "--gdu" "$(_check_pkg "gdu")"
  table_row "zoxide" "--zoxide" "$(_check_pkg "zoxide")"
  table_row "Starship" "--starship" "$(_check_pkg "starship")"
  table_row "sd" "--sd" "$(_check_pkg "sd")"
  table_row "glow" "--glow" "$(_check_pkg "glow")"
  table_row "gum" "--gum" "$(_check_pkg "gum")"
  table_row "yazi" "--yazi" "$(_check_pkg "yazi")"
  table_row "hexyl" "--hexyl" "$(_check_pkg "hexyl")"
  table_row "tokei" "--tokei" "$(_check_pkg "tokei")"
  table_row "hyperfine" "--hyperfine" "$(_check_pkg "hyperfine")"
  table_row "just" "--just" "$(_check_pkg "just")"
  table_row "age" "--age" "$(_check_pkg "age")"
  table_row "rclone" "--rclone" "$(_check_pkg "rclone")"
  table_row "aria2" "--aria2" "$(_check_pkg "aria2")"
  table_row "xh" "--xh" "$(_check_pkg "xh")"
  table_row "gping" "--gping" "$(_check_pkg "gping")"
  table_row "tealdeer" "--tealdeer" "$(_check_pkg "tealdeer")"
  table_row "httpie" "--httpie" "$(_check_pkg "httpie")"
  table_row "hurl" "--hurl" "$(_check_pkg "hurl")"
  table_row "oha" "--oha" "$(_check_pkg "oha")"
  table_row "jujutsu" "--jujutsu" "$(_check_pkg "jujutsu")"
  table_row "git-cliff" "--git-cliff" "$(_check_pkg "git-cliff")"
  table_row "cargo-audit" "--cargo-audit" "$(_check_pkg "cargo-audit")"
  table_row "shellcheck" "--shellcheck" "$(_check_pkg "shellcheck")"
  table_row "nmap" "--nmap" "$(_check_pkg "nmap")"
  table_row "netcat-openbsd" "--netcat-openbsd" "$(_check_pkg "netcat-openbsd")"
  table_row "iproute2" "--iproute2" "$(_check_pkg "iproute2")"
  table_row "dnsutils" "--dnsutils" "$(_check_pkg "dnsutils")"
  table_row "traceroute" "--traceroute" "$(_check_pkg "traceroute")"
  table_row "whois" "--whois" "$(_check_pkg "whois")"
  table_row "socat" "--socat" "$(_check_pkg "socat")"
  table_row "choose" "--choose" "$(_check_pkg "choose")"
  table_row "bmon" "--bmon" "$(_check_pkg "bmon")"
  table_row "CMake" "--cmake" "$(_check_pkg "cmake")"
  table_row "Ninja" "--ninja" "$(_check_pkg "ninja")"
  table_row "GDB" "--gdb" "$(_check_pkg "gdb")"
  table_row "LLDB" "--lldb" "$(_check_pkg "lldb")"
  table_row "strace" "--strace" "$(_check_pkg "strace")"
  table_row "ncdu" "--ncdu" "$(_check_pkg "ncdu")"
  table_row "duf" "--duf" "$(_check_pkg "duf")"
  table_row "dust" "--dust" "$(_check_pkg "dust")"
  table_row "procs" "--procs" "$(_check_pkg "procs")"
  table_row "valgrind" "--valgrind" "$(_check_pkg "valgrind")"
  table_row "fish" "--fish" "$(_check_pkg "fish")"
  table_row "nushell" "--nushell" "$(_check_pkg "nushell")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install dev --gh --fzf --jq${NC}"
  log_info "Install all: ${D_CYAN}corex install dev${NC}"
  echo
}

# ===== LIST NODE =====
_list_npm() {
  echo
  box "Node.js Global Modules"
  echo
  log_info "Available modules and install commands:"
  echo

  table_start "Module" "Install Flag" "Command" "Status"
  table_row "TypeScript" "--typescript" "tsc" "$(_check_cmd "tsc")"
  table_row "NestJS CLI" "--nestjs" "nest" "$(_check_cmd "nest")"
  table_row "Prettier" "--prettier" "prettier" "$(_check_cmd "prettier")"
  table_row "Live Server" "--live-server" "live-server" "$(_check_cmd "live-server")"
  table_row "Localtunnel" "--localtunnel" "lt" "$(_check_cmd "lt")"
  table_row "Vercel CLI" "--vercel" "vercel" "$(_check_cmd "vercel")"
  table_row "Markserv" "--markserv" "markserv" "$(_check_cmd "markserv")"
  table_row "PSQL Format" "--psqlformat" "psqlformat" "$(_check_cmd "psqlformat")"
  table_row "NPM Check Updates" "--ncu" "ncu" "$(_check_cmd "ncu")"
  table_row "Ngrok" "--ngrok" "ngrok" "$(_check_cmd "ngrok")"
  table_row "Turbopack" "--turbopack" "next-turbopack" "$(_check_cmd "next-turbopack")"
  table_row "ts-node" "--ts-node" "ts-node" "$(_check_cmd "ts-node")"
  table_row "nodemon" "--nodemon" "nodemon" "$(_check_cmd "nodemon")"
  table_row "pm2" "--pm2" "pm2" "$(_check_cmd "pm2")"
  table_row "http-server" "--http-server" "http-server" "$(_check_cmd "http-server")"
  table_row "eslint" "--eslint" "eslint" "$(_check_cmd "eslint")"
  table_row "webpack" "--webpack" "webpack" "$(_check_cmd "webpack")"
  table_row "vite" "--vite" "vite" "$(_check_cmd "vite")"
  table_row "turbo" "--turbo" "turbo" "$(_check_cmd "turbo")"
  table_row "ts-language-server" "--typescript-language-server" "tsserver" "$(_check_cmd "tsserver")"
  table_row "Netlify CLI" "--netlify-cli" "netlify" "$(_check_cmd "netlify")"
  table_row "Wrangler" "--wrangler" "wrangler" "$(_check_cmd "wrangler")"
  table_row "Firebase Tools" "--firebase-tools" "firebase" "$(_check_cmd "firebase")"
  table_row "Supabase" "--supabase" "supabase" "$(_check_cmd "supabase")"
  table_row "Commitizen" "--commitizen" "cz" "$(_check_cmd "cz")"
  table_row "concurrently" "--concurrently" "concurrently" "$(_check_cmd "concurrently")"
  table_row "cross-env" "--cross-env" "cross-env" "$(_check_cmd "cross-env")"
  table_row "rimraf" "--rimraf" "rimraf" "$(_check_cmd "rimraf")"
  table_row "serve" "--serve" "serve" "$(_check_cmd "serve")"
  table_row "json-server" "--json-server" "json-server" "$(_check_cmd "json-server")"
  table_row "standard-version" "--standard-version" "standard-version" "$(_check_cmd "standard-version")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install npm --typescript --prettier${NC}"
  log_info "Install all: ${D_CYAN}corex install npm${NC}"
  echo
}

# ===== LIST SHELL =====
_list_shell() {
  echo
  box "ZSH Shell Plugins"
  echo
  log_info "Available plugins and install commands:"
  echo

  table_start "Plugin" "Install Flag" "Status"
  table_row "powerlevel10k" "--powerlevel10k" "$(_check_plugin "powerlevel10k")"
  table_row "zsh-defer" "--zsh-defer" "$(_check_plugin "zsh-defer")"
  table_row "zsh-autosuggestions" "--zsh-autosuggestions" "$(_check_plugin "zsh-autosuggestions")"
  table_row "zsh-syntax-highlighting" "--zsh-syntax-highlighting" "$(_check_plugin "zsh-syntax-highlighting")"
  table_row "zsh-history-substring-search" "--history-substring" "$(_check_plugin "zsh-history-substring-search")"
  table_row "zsh-completions" "--zsh-completions" "$(_check_plugin "zsh-completions")"
  table_row "fzf-tab" "--fzf-tab" "$(_check_plugin "fzf-tab")"
  table_row "zsh-you-should-use" "--you-should-use" "$(_check_plugin "zsh-you-should-use")"
  table_row "zsh-autopair" "--zsh-autopair" "$(_check_plugin "zsh-autopair")"
  table_row "zsh-better-npm-completion" "--better-npm" "$(_check_plugin "zsh-better-npm-completion")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install shell --powerlevel10k --fzf-tab${NC}"
  log_info "Install all: ${D_CYAN}corex install shell${NC}"
  echo
}

# ===== LIST UI =====
_list_ui() {
  echo
  box "Termux UI Components"
  echo
  log_info "Available components and install commands:"
  echo

  table_start "Component" "Install Flag" "Status"
  table_row "Meslo Nerd Font" "--font" "$(_check_file "$HOME/.termux/font.ttf")"
  table_row "Extra Keys" "--extra-keys" "$(_check_extra_keys)"
  table_row "Cursor Color" "--cursor" "$(_check_file "$HOME/.termux/colors.properties")"
  table_row "Startup Banner" "--banner" "$(_grep_config "$HOME/.zshrc" "# ===== CorexTerm Banner =====" "$HOME/.bashrc")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install ui --font --extra-keys${NC}"
  log_info "Install all: ${D_CYAN}corex install ui${NC}"
  echo
}

# ===== LIST AUTOMATION =====
_list_auto() {
  echo
  box "Automation Tools"
  echo
  log_info "Available tools and install commands:"
  echo

  table_start "Tool" "Install Flag" "Command" "Status"
  table_row "n8n" "--n8n" "n8n" "$(_check_cmd "n8n")"
  table_end

  echo
  log_info "Install specific: ${D_CYAN}corex install auto --n8n${NC}"
  log_info "Install all: ${D_CYAN}corex install auto${NC}"
  echo
}

# ===== HELPER FUNCTIONS =====

# Check if command exists
_check_cmd() {
  local cmd="$1"
  if command -v "$cmd" &>/dev/null; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if package is installed via pkg
_check_pkg() {
  local pkg="$1"
  if dpkg -s "$pkg" 2>/dev/null | grep -q "Status: install ok installed"; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if directory exists
_check_dir() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if file exists
_check_file() {
  local file="$1"
  if [[ -f "$file" ]]; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if extra-keys are configured by CorexTerm
_check_extra_keys() {
  if grep -qF "terminal-cursor-blink-rate=500" "$HOME/.termux/termux.properties" 2>/dev/null; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if ZSH plugin exists
_check_plugin() {
  local plugin="$1"
  if [[ -d "$HOME/.zsh-plugins/$plugin" ]]; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}

# Check if pattern exists in config file (with fallback)
_grep_config() {
  local primary="$1"
  local pattern="$2"
  local fallback="$3"

  if [[ -f "$primary" ]] && grep -qF "$pattern" "$primary" 2>/dev/null; then
    echo -e "${D_GREEN}installed${NC}"
  elif [[ -n "$fallback" && -f "$fallback" ]] && grep -qF "$pattern" "$fallback" 2>/dev/null; then
    echo -e "${D_GREEN}installed${NC}"
  else
    echo -e "${D_RED}not installed${NC}"
  fi
}
