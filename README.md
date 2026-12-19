# CorexTerm — Modular Dev Environment

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> **CorexTerm fork additions (Mark44928):**
> - `corex fleet` — catalogue of the 27-repo Mark44928 family (games, chat, calculators, terminal tools, themes, Android, web)
> - `corex install mark` — clone the 25 sibling tools into `~/Mark44928`; `corex update mark` pulls them
>
> Upstream: [DevCoreXOfficial/core-termux](https://github.com/DevCoreXOfficial/core-termux)

<img src="docs/screenshot.png" width="760" alt="CorexTerm screenshot">

<img src="docs/screenshot-cli.png" width="640" alt="CorexTerm CLI screenshot">

<p align="center">
  <strong>BUILD. CODE. AUTOMATE.</strong>
</p>

<p align="center">
  <a href="https://github.com/Mark44928/CorexTerm">
    <img src="https://img.shields.io/badge/version-4.27.2-0078D4?style=for-the-badge&logo=appveyor" alt="Version">
  </a>
  <a href="https://github.com/Mark44928/CorexTerm/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/license-MIT-0078D4?style=for-the-badge&logo=bookstack" alt="License">
  </a>
  <a href="https://termux.dev/">
    <img src="https://img.shields.io/badge/platform-Termux%20%7C%20Android-0078D4?style=for-the-badge&logo=android" alt="Platform">
  </a>
</p>

<p align="center">
  <a href="https://github.com/Mark44928/CorexTerm/stargazers">
    <img src="https://img.shields.io/github/stars/Mark44928/CorexTerm?style=for-the-badge&logo=github&color=f5c542" alt="Stars">
  </a>
  <a href="https://github.com/Mark44928/CorexTerm/network/members">
    <img src="https://img.shields.io/github/forks/Mark44928/CorexTerm?style=for-the-badge&logo=github&color=94a3b8" alt="Forks">
  </a>
  <a href="https://github.com/Mark44928/CorexTerm/issues">
    <img src="https://img.shields.io/github/issues/Mark44928/CorexTerm?style=for-the-badge&logo=github&color=ef4444" alt="Issues">
  </a>
  <a href="https://github.com/Mark44928/CorexTerm/pulls">
    <img src="https://img.shields.io/github/issues-pr/Mark44928/CorexTerm?style=for-the-badge&logo=github&color=22c55e" alt="Pull Requests">
  </a>
</p>

<p align="center">
  <a href="https://mark44928.github.io/CorexTerm/">
    <img src="https://img.shields.io/badge/%F0%9F%9A%80_Get%20Started-0078D4?style=for-the-badge" alt="Get Started">
  </a>
</p>

<br>

**COREXTERM** is a _modular dev environment_ that turns Termux into a complete development workstation. Through a single corex CLI, it provides a modular system that covers the full developer stack: programming languages, databases, AI agents, code editors, shell configuration, and automation — all manageable with simple, consistent commands like `corex install`, `corex update`, and `corex uninstall`.

> [!IMPORTANT]
> This project is designed exclusively for **Termux on Android** and is not supported on other platforms.

---

## Quick Installation

```bash
curl -fsSL https://raw.githubusercontent.com/Mark44928/CorexTerm/main/install.sh | bash
```

Then run:

```bash
corex
```

---

## Main Commands

| Command | Description |
|---------|-------------|
| [`corex --version`](#corex---version) | Show current version |
| [`corex agent`](#corex-agent) | Local AI assistant & task agent |
| [`corex brain`](#corex-brain) | Second brain — save and search memories |
| [`corex env`](#corex-env) | Manage environment variables |
| [`corex install`](#corex-install) | Install specific modules |
| [`corex show`](#corex-show) | Show tool documentation |
| [`corex update`](#corex-update) | Update modules or framework |
| [`corex uninstall`](#corex-uninstall) | Remove installed modules |
| [`corex reinstall`](#corex-reinstall) | Uninstall + reinstall modules |
| [`corex voice`](#corex-voice) | Speech-to-agent via microphone |
| [`corex open`](#corex-open) | Open documentation in browser |
| [`corex list`](#corex-list) | List available tools in modules |
| [`corex pg`](#corex-pg) | PostgreSQL database manager |
| [`corex init`](#corex-init) | Configure existing projects |
| [`corex fleet`](#corex-fleet) | Catalogue the Mark44928 fleet (27 repos) |

---

## Common Modules

These modules are available across most commands (`corex list`, `corex install`, `corex update`, `corex reinstall`, `corex uninstall`, `corex show`, and `corex open`):

| Module | Description |
|--------|-------------|
| `lang` | Language packages (Node.js, Python, Perl, PHP, Rust, C/C++, Go, Bun.js) |
| `db` | Databases (PostgreSQL, MariaDB, SQLite, MongoDB, Redis) |
| `ai` | AI agents and coding assistants — see [AI Agents](#ai-agents) |
| `editor` | Code editor components (Neovim, NvChad) |
| `dev` | Development tools (gh, wget, curl, fzf, lsd, bat, etc.) |
| `npm` | Node.js global npm packages |
| `shell` | ZSH plugins |
| `ui` | Termux UI components |
| `auto` | Automation tools (n8n) |

---

## AI Agents

The `ai` module installs AI-powered coding agents and assistants. Install all agents or pick specific ones with `--flag`:

```bash
corex install ai                    # Install all agents
corex install ai --opencode --ollama  # Install only OpenCode and Ollama
```

| Agent | Flag | Description |
|-------|------|-------------|
| **Qwen Code** | `--qwen-code` | Alibaba's AI coding assistant |
| **Gemini CLI** | `--gemini-cli` | Google's AI assistant with Gemini |
| **Claude Code** | `--claude-code` | Anthropic's CLI tool with Claude AI |
| **Mistral Vibe** | `--mistral-vibe` | Command-line coding assistant powered by Mistral's models |
| **OpenClaude** | `--openclaude` | Open source Claude Code alternative |
| **OpenClaw** | `--openclaw` | Personal AI Assistant |
| **Ollama** | `--ollama` | Run open-source LLMs locally on Termux |
| **Codex CLI** | `--codex` | Coding agent from OpenAI that runs locally on your computer |
| **OpenCode** | `--opencode` | Open-source agent that helps you write code in your terminal |
| **Qoder** | `--qoder` | A terminal-native AI coding partner—and an agent engine you can build on |
| **KiloCode CLI** | `--kilocode-cli` | The open source coding agent for building with AI in VS Code, JetBrains, or the CLI |
| **Cactus Needle** | `--cactus-needle` | 26M function-call model for tool-call generation — inference and finetuning from the terminal |
| **KeelCode** | `--keelcode` | Hosted coding agent for your terminal — inspect a project, edit files, run commands, and verify its work |
| **Kimchi** | `--kimchi` | Terminal coding agent powered by Kimchi's multi-model orchestration |
| **MiMoCode** | `--mimocode` | Xiaomi's AI coding agent — fast, local, and open-source |
| **Engram** | `--engram` | Persistent memory system for coding agents |
| **CodeGraph** | `--codegraph` | Analyzes your codebase structure and dependencies |
| **Pi Coding Agent** | `--pi` | Minimal terminal coding harness — adapt Pi to your workflows |
| **Antigravity CLI** | `--antigravity-cli` | Lightweight, terminal-first surface for Antigravity agents |
| **MiniMax CLI** | `--minimax-cli` | Generate text, images, video, speech, and music from the terminal |
| **Oh-My-Pi** | `--oh-my-pi` | Autonomous coding agent that learns your codebase and writes production-ready code |
| **Gentle AI** | `--gentle-ai` | Ecosystem, Frameworks, Workflows for AI coding agents |
| **Gentleman Guardian Angel** | `--gga` | Provider-agnostic AI code review for every commit |
| **Hermes Agent** | `--hermes-agent` | The self-improving AI agent built by Nous Research |
| **Kimi Code** | `--kimi-code` | Kimi Code CLI — The Starting Point for Next-Gen Agents |
| **Command Code** | `--command-code` | The coding agent that learns your coding taste |
| **Freebuff** | `--freebuff` | A 100% free coding agent, right from your terminal |
| **Context7** | `--ctx7` | Live documentation provider for AI coding agents |
| **OpenSpec** | `--openspec` | Spec-Driven Development framework for AI coding agents |
| **SuperCode CLI** | `--supercode` | Open source SWE agent — free models included, or bring your own |
| **Cline CLI** | `--cline` | The open source coding agent in your IDE and terminal |
| **AMP Code CLI** | `--ampcode` | AMP — coding agent by Sourcegraph for the terminal |
| **Cursor CLI** | `--cursor-cli` | Deliver code with agents directly from your terminal |
| **Droid Factory** | `--droid-factory` | Factory's AI coding agent — droid CLI for the terminal |
| **Hugging Face CLI** | `--hugging-face` | Official Hugging Face Hub CLI — download, upload, and manage models, datasets, Spaces, buckets, and Jobs |
| **Cactus Compute** | `--cactus` | Cactus Engine CLI — hybrid edge-cloud AI inference engine for mobile, wearable, and edge devices (cactus-compute) |
| **Walkie** | `--walkie` | P2P communication CLI for AI agents — encrypted serverless mesh so agents and humans can chat |

---

## Detailed Commands

### `corex --version`

Display the installed version of CorexTerm.

```bash
corex --version
```

**Output:**
```
4.27.2
```

---

### `corex agent`

Local AI assistant and task agent backed by an OpenAI-compatible endpoint (default: `gemma-4-e2b-it-cq4` served by Cactus Engine on `http://127.0.0.1:8000/v1`). `ask` answers questions with colored markdown; `run` is a full agent that writes files and runs commands on your machine. If the model server is down, the agent starts `cactus` in the background (logs → `~/.cache/core-termux/core-agent.log`) and stops it when you leave the interactive shell.

```bash
corex agent ask -p "Explain rsync"                     # One-shot question
corex agent run -p "create a backup script"            # One-shot task (files + commands)
corex agent ask                                        # Interactive chat shell
corex agent run                                        # Interactive agent shell
corex agent status                                     # Endpoint/model status
corex agent config                                     # Show or edit saved settings
```

**Options (ask & run):**

| Option | Description |
|--------|-------------|
| `-p, --prompt <text>` | Task/question (omit for the interactive shell) |
| `-m, --model <name>` | Model id (default: `gemma-4-e2b-it-cq4`) |
| `-u, --endpoint <url>` | OpenAI-compatible endpoint (default: `http://127.0.0.1:8000/v1`) |
| `-t, --temperature <n>` | Sampling temperature (default: `0.3`) |
| `--max-tokens <n>` | Max output tokens (default: `2048`) |
| `-w, --workspace <dir>` | Agent working dir (run mode, default: `$PWD`) |
| `-n, --max-iterations <n>` | Agent loop limit (default: `12`) |
| `-y, --yes` | Auto-approve commands (skip y/N prompt) |
| `--plan` | Plan mode (read-only): no file writes, write commands blocked |
| `--build` | Build mode (default): files and commands applied |

**Files & commands:**

- Type `@name` in a message to attach a file's contents (live fzf picker while typing)
- Start a message with `!` for shell mode (e.g. `!git status`) — the output is added to the agent's context
- Commands from the model run only after your `y/N` confirmation (`-y` auto-approves)
- Press `ESC ESC` at any prompt to cancel the agent
- The interactive REPL remembers the conversation and shows `[context % · elapsed]` after each answer/task
- Dictate your prompt with `/voice` (Termux:API)

**Interactive slash commands:** `/help`, `/model <name>`, `/endpoint <url>`, `/temp <n>`, `/max <n>`, `/workspace <dir>`, `/plan`, `/build`, `/voice`, `/clear`, `/history`, `/status`, `/exit`

**Plan vs Build mode:** in **Plan mode** (`--plan` or `/plan`) the agent is read-only — `## File:` blocks are ignored, write commands (rm, mv, mkdir, redirections, git commit, package installs...) are blocked, and only read-only commands (ls, cat, sed -n, grep, git status...) run. Use it to explore and get a concrete plan before touching anything, then switch to **Build mode** (`/build`) to apply it.

**Reading files:** a file attached with `@` is passed to the agent with its FULL content, so the agent already has it in context and doesn't need to re-read it. A `## File:` heading never precedes a command: a command-in-File slip is reinterpreted as a command instead of overwriting your file.

**Example session:**

```bash
$ corex agent ask

    you ▸ explain git rebase vs merge

    git rebase rewrites the history of your current branch...
```

> **Tip:** `corex agent` also runs as a walkie agent — `walkie agent <channel> --cli core`.

---

### `corex env`

Manage environment variables in your shell rc file (`.zshrc` or `.bashrc`). All operations are interactive.

```bash
corex env                     # Show help
corex env set                 # Add or update a variable (value is hidden while typing)
corex env unset               # Remove a variable (shows list to choose from)
corex env ls                  # List all user-defined variables
```

**Features:**

- Values are hidden with ● when typing (safe for API keys and tokens)
- Detects existing variables and warns before replacing
- Removes all definitions of the same variable name
- Writes to `.zshrc` if it exists, otherwise `.bashrc`

**Example session:**

```bash
$ corex env set

    ┌─────────────────────────────────────────┐
    │         Set Environment Variable        │
    └─────────────────────────────────────────┘

    ┌─ Variable name
    └─▶ OPENAI_API_KEY

    ┌─ Value for OPENAI_API_KEY
    │  (input will be hidden)
    └─▶ ●●●●●●●●●●●●●●

     Variable OPENAI_API_KEY set in .zshrc
    • Run: source .zshrc to apply

$ corex env ls

    ─────── Environment Variables ───────

    File: .zshrc

    OPENAI_API_KEY              = sk-...
    DATABASE_URL                = postgresql://...

    ──────────────────────────────────────
    2 variable(s) in .zshrc
```

---

### `corex brain`

Save and search personal learnings and memories — your second brain in markdown files. All operations are local, synced optionally to a private GitHub repo.

```bash
corex brain                    # Dashboard with stats
corex brain init               # Initialize brain directory and GitHub repo
corex brain save               # Interactive: save a new memory
corex brain search <query>     # Search memories by keywords or tags
corex brain ls [category]      # List memories by category
corex brain edit               # Edit a memory in your $EDITOR
corex brain edit <slug>        # Edit a memory by slug name
corex brain delete             # Delete a memory permanently
corex brain show <slug>        # View a memory with its relations
corex brain reset              # Destroy the entire brain
corex brain graph              # Visual map of all connections
corex brain skill              # Create an AI skill from memories
corex brain relate             # Link two memories interactively
corex brain sync               # Push/pull to GitHub private repo
```

**Memory format (AI-consumable markdown):**

```markdown
---
title: React Hook Form + Zod validation
tags: [react, forms, typescript, zod]
created: 2026-06-23
category: frontend
related: [nextjs-server-actions]
---

# React Hook Form + Zod validation

After hours of testing, the combination that worked...
```

**Features:**

- Categorized folders (`frontend/`, `devops/`, `linux/`, etc.) with tags for cross-relations
- Auto-suggests relations based on shared tags when saving
- Values hidden with ● when typing for API keys and tokens
- Syncs to a private GitHub repo via `gh` for backup across devices
- Markdown frontmatter consumable by AI agents

**Example session:**

```bash
$ corex brain save

    ┌─────────────────────────────────────────┐
    │            Save a New Memory            │
    └─────────────────────────────────────────┘

    ┌─ Title
    └─▶ React Hook Form + Zod patterns

    Existing categories:
    • frontend
    • devops

    ┌─ Category
    └─▶ frontend

    ┌─ Tags (comma separated)
    └─▶ react, forms, zod, typescript

    Write your content below (Ctrl+D to finish, Ctrl+C to cancel):

    After hours testing, the definitive combination...
    [Ctrl+D]

     Memory saved to frontend/2026-06-23_react-hook-form-zod-patterns.md
```

---

### `corex voice`

Capture voice from the microphone, review it in nvim, and launch an AI agent.

```bash
corex voice                    # Show help
corex voice <agent>            # Capture → nvim → launch agent
corex voice text               # Capture → nvim → print to stdout
corex voice !                  # Alias for 'text'
```

**Requirements:**
- Termux:API package: `pkg install termux-api`
- Neovim for editing: `corex install editor`
- Termux:API app: https://devcorex-web.vercel.app/termux/api

> **Note:** `corex voice` automatically runs `termux-api-start` before capturing audio to ensure the Termux:API service is running.

**Supported agents:**

| Agent | Command |
|-------|---------|
| `opencode` | `opencode run "prompt"` |
| `qoder` | `qodercli -p "prompt"` |
| `claude-code` | `claude -p "prompt"` |
| `codex` | `codex "prompt"` |
| `gemini-cli` | `gemini -p "prompt"` |
| `hermes-agent` | `hermes chat -q "prompt"` |
| `kilocode-cli` | `kilo run "prompt"` |
| `kimi-code` | `kimi -p "prompt"` |
| `mimocode` | `mimo run "prompt"` |
| `mistral-vibe` | `vibe --prompt "prompt"` |
| `openclaude` | `openclaude --bg "prompt"` |
| `pi` | `pi -p "prompt"` |
| `qwen-code` | `qwen -p "prompt"` |
| `text` | Print prompt to stdout |

**Example session:**

```bash
$ corex voice opencode

    ➜ Listening through the microphone...
    ➜ Review the prompt in nvim, fix mistakes, then save and quit
    ➜ Launching opencode with prompt…

    # opencode opens with the voice-transcribed prompt
```

---

### `corex show`

Display help documentation for any installed tool. Documentation is loaded from the tool's `README.md` file in its module directory.

```bash
corex show                    # Show help
corex show <module>           # List all tools in a module
corex show <module> --<tool>  # Show specific tool documentation
```

**Examples:**

```bash
corex show ai --opencode      # Show OpenCode documentation
corex show db --postgresql    # Show PostgreSQL documentation
corex show npm --typescript   # Show TypeScript documentation
```

**Colorized output:** If `bat` is installed, documentation is displayed with syntax highlighting. Otherwise, plain text is shown.

---

### `corex list`

List available tools in a module and their installation status.

```bash
corex list                     # Show help
corex list <module>            # List tools in specific module
```

All modules from [Common Modules](#common-modules) are valid targets.

---

### `corex install`

Install individual modules or specific tools within modules.

```bash
corex install                  # Show help
corex install <module>         # Install entire module
corex install <module> --tool1 --tool2  # Install specific tools
```

All modules from [Common Modules](#common-modules) are valid targets.

**Install entire module:**

```bash
corex install ai               # Install all AI tools
corex install db               # Install all databases
corex install dev              # Install all development tools
```

**Install specific tools:**

```bash
corex install ai --qwen-code --ollama          # Install only Qwen Code and Ollama
corex install db --postgresql --sqlite         # Install only PostgreSQL and SQLite
corex install dev --gh --fzf --jq              # Install only gh, fzf, and jq
corex install npm --typescript --prettier      # Install only TypeScript and Prettier
```

> **Tip:** Run `corex list <module>` to see all available tools and their flags.

> **Fleet:** `corex install mark` clones the Mark44928 family (25 sibling tools) into `~/Mark44928`. See [`corex fleet`](#corex-fleet) for the catalogue.

---

### `corex update`

Update modules or the complete framework.

```bash
corex update                   # Show help
corex update <target>          # Update specific target
corex update <target> --tool1 --tool2  # Update specific tools
corex update corex              # Update framework only
```

In addition to all [Common Modules](#common-modules), `corex update` also supports:

| Target | Description |
|--------|-------------|
| `corex` | CorexTerm framework only |
| `mark` | Cloned Mark44928 fleet repos (git pull) |

**Update entire module:**

```bash
corex update ai               # Update all AI tools
corex update db               # Update all databases
```

**Update specific tools:**

```bash
corex update ai --qwen-code --ollama          # Update only Qwen Code and Ollama
corex update db --postgresql --sqlite         # Update only PostgreSQL and SQLite
corex update dev --gh --fzf --jq             # Update only gh, fzf, and jq
```

---

### `corex uninstall`

Remove installed modules or specific tools.

```bash
corex uninstall                # Show help
corex uninstall <target>       # Uninstall specific target
corex uninstall <target> --tool1 --tool2  # Uninstall specific tools
```

In addition to all [Common Modules](#common-modules), `corex uninstall` supports per-module and per-tool removal. No "uninstall all" — remove only what you need.

**Uninstall specific tools:**

```bash
corex uninstall ai --qwen-code --ollama        # Uninstall only Qwen Code and Ollama
corex uninstall db --postgresql --sqlite       # Uninstall only PostgreSQL and SQLite
corex uninstall dev --gh --fzf                 # Uninstall only gh and fzf
```

---

### `corex reinstall`

Reinstall modules or specific tools — uninstalls then installs from scratch.

```bash
corex reinstall                # Show help
corex reinstall <target>       # Reinstall specific target
corex reinstall <target> --tool1 --tool2  # Reinstall specific tools
```

In addition to all [Common Modules](#common-modules), `corex reinstall` supports per-module and per-tool reinstallation. No "reinstall all".

**Reinstall specific tools:**

```bash
corex reinstall ai --opencode --ollama       # Reinstall only OpenCode and Ollama
corex reinstall db --postgresql --sqlite     # Reinstall only PostgreSQL and SQLite
corex reinstall dev --gh --fzf               # Reinstall only gh and fzf
```

---

### `corex open`

Open official documentation in browser

```bash
corex open                     # Show help
corex open <target>            # Open official documentation in browser
```

All [Common Modules](#common-modules) are valid targets, plus:

| Target | Description |
|--------|-------------|
| `corex` | CorexTerm documentation |
| `site` | CorexTerm website |

---

### `corex pg`

PostgreSQL database manager.

```bash
corex pg                       # Show help
corex pg start                 # Start server
corex pg stop                  # Stop server
corex pg restart               # Restart server
corex pg status                # Check status
corex pg init                  # Initialize database
corex pg create <name>         # Create database
corex pg drop <name>           # Drop database
corex pg list                  # List databases
corex pg shell                 # Open psql console
```

**Features:**
- Automatic data directory detection
- Support for existing installations
- Logs in `~/.cache/core-termux/postgresql.log`

---

### `corex init`

Configure existing projects with predefined dependencies, folder structure, and tooling. Detects your package manager (npm, pnpm, yarn, or bun) and installs dependencies accordingly.

```bash
corex init                     # Auto-detect project type and configure
corex init <template>          # Configure with specific template
```

**What it does:**

1. **Detects package manager** — Automatically identifies npm, pnpm, yarn, or bun from lock files or installed binaries
2. **Installs dependencies** — Adds optional packages based on your selections (Zustand, React Query, Zod, etc.)
3. **Creates folder structure** — Sets up a modular architecture with `src/components/`, `src/services/`, `src/hooks/`, etc.
4. **Generates config files** — Creates `.prettierrc`, `.env.example`, `tsconfig.json`, and other project-specific files
5. **Preserves existing scripts** — Does not modify `package.json` scripts, so your `dev`, `build`, and `start` commands stay as your template set them

**Available templates:**

| Template | Description |
|----------|-------------|
| `next` | Next.js with optional Turbopack, TypeScript, Tailwind CSS |
| `react` | React + Vite with modern structure |
| `nest` | NestJS with TypeORM and authentication |
| `express` | Express API with TypeScript + TypeORM + migrations |

**Usage:**

```bash
cd my-next-app && corex init next
cd my-react-app && corex init react
cd api && corex init express
cd backend && corex init nest
```

**Example:**

```bash
$ cd my-next-app && corex init next

──────────────────────────────────────────────────────────────
╭────────────────────────────────╮
│ Configuring Next.js Project    │
╰────────────────────────────────╯
──────────────────────────────────────────────────────────────

    ➜ Package manager detected: pnpm

    ┌─ Configure Turbopack (faster dev/build)? [Y/n]
    └─▶ y

    ┌─ Install Zustand (state management)? [Y/n]
    └─▶ y

    ┌─ Create modular folder structure? [Y/n]
    └─▶ y

─────────────────── Creating folder structure ────────────────
     Created src/components/ui
     Created src/components/layout
     Created src/services
     Created src/hooks
     Created src/store
     Created src/types
     Created src/config
     Created src/providers

──────────────────────────────────────────────────────────────
     Next.js configured!
──────────────────────────────────────────────────────────────
```

---

### `corex fleet`

Catalogue the Mark44928 fleet — the 27-repo family of mostly small tools for Termux + Linux; a few TUIs lean on FTXUI or Textual. Read-only: no installs, no side effects.

```bash
corex fleet            # Show the catalogue (default)
corex fleet --json     # Machine-readable JSON catalogue
corex fleet --help     # Show help
```

The 26 repos below plus the [Mark44928 hub](https://mark44928.github.io/Mark44928/) (profile) repo make up the 27-repo family. Repos marked **live** / **play** have a published web demo on GitHub Pages. Every repo lives at `github.com/Mark44928/<name>`.

| Group | Repo | Demo | Description |
|-------|------|------|-------------|
| Games | [SnakTUI](https://github.com/Mark44928/SnakTUI) | [live](https://mark44928.github.io/SnakTUI/) | terminal Snake: power-ups, 14 themes, scores |
| Games | [Solvamath](https://github.com/Mark44928/Solvamath) | [live](https://mark44928.github.io/Solvamath/) | math puzzles: 8 families, 4 modes, streaks |
| Games | [PlusaChess](https://github.com/Mark44928/PlusaChess) | — | terminal chess in C++17 + FTXUI |
| Games | [GrubBlastersHTML](https://github.com/Mark44928/GrubBlastersHTML) | [play](https://mark44928.github.io/GrubBlastersHTML/) | turn-based artillery, zero dependencies |
| Games | [LinuBirth](https://github.com/Mark44928/LinuBirth) | [live](https://mark44928.github.io/LinuBirth/) | Linus Torvalds birthday countdown, web + CLI |
| Games | [TuxMorph](https://github.com/Mark44928/TuxMorph) | [live](https://mark44928.github.io/TuxMorph/) | living ASCII Tux reacts to load, RAM, time |
| AI & chat | [OhMyTux](https://github.com/Mark44928/OhMyTux) | [live](https://mark44928.github.io/OhMyTux/) | run a command, get roasted for it |
| AI & chat | [OneShotAITux](https://github.com/Mark44928/OneShotAITux) | [live](https://mark44928.github.io/OneShotAITux/) | one-shot keyless chat: Tux answers only |
| AI & chat | [KeylessChat](https://github.com/Mark44928/KeylessChat) | [live](https://mark44928.github.io/KeylessChat/) | AI chat with no login; free models or key |
| Calculators | [Plusalator](https://github.com/Mark44928/Plusalator) | — | Qalculate-style REPL, C++17, single binary |
| Calculators | [Pythonator](https://github.com/Mark44928/Pythonator) | — | pure-stdlib Python calculator; no eval() |
| Calculators | [CalculaHTML](https://github.com/Mark44928/CalculaHTML) | [live](https://mark44928.github.io/CalculaHTML/) | calculator PWA in a single HTML file |
| Terminal tools | [Plusafetch](https://github.com/Mark44928/Plusafetch) | — | modular C++23 system fetch for Termux |
| Terminal tools | [Weatui](https://github.com/Mark44928/Weatui) | — | weather TUI on Open-Meteo: cities, 7-day |
| Terminal tools | [Passagen](https://github.com/Mark44928/Passagen) | [live](https://mark44928.github.io/Passagen/) | password generator: passwords + xkcd phrases |
| Terminal tools | [NoNameOS](https://github.com/Mark44928/NoNameOS) | — | a mini OS in your terminal: shell, games |
| Terminal tools | [core-termux](https://github.com/Mark44928/CorexTerm) | — | this repo — modular dev environment (corex) |
| Themes | [Greenit](https://github.com/Mark44928/Greenit) | — | green color scheme: Vim, Neovim, Emacs, Zsh |
| Themes | [Bluney](https://github.com/Mark44928/Bluney) | — | blue color scheme for the same crowd |
| Themes | [Yellen](https://github.com/Mark44928/Yellen) | — | yellow color scheme for the same crowd |
| Themes | [FlufflessPrompt](https://github.com/Mark44928/FlufflessPrompt) | — | quiet Oh My Zsh theme: git state, clock |
| Android | [Easy-Termux-Package-Manager](https://github.com/Mark44928/Easy-Termux-Package-Manager) | — | single-file bash package manager |
| Android | [android12-fastfetch](https://github.com/Mark44928/android12-fastfetch) | — | fastfetch config tuned for Android 12 + X11 |
| Android | [Android9-audios](https://github.com/Mark44928/Android9-audios) | — | 217 Android 9 ringtones, alarms, UI sounds |
| Android | [debloat-android-tv](https://github.com/Mark44928/debloat-android-tv) | — | anti-bloatware list for Android TV boxes |
| Web & media | [M3UonWeb](https://github.com/Mark44928/M3UonWeb) | [live](https://mark44928.github.io/M3UonWeb/) | play M3U/M3U8 in the browser; offline PWA |

**Clone the family:**

```bash
corex install mark     # Clone the 25 sibling tools into ~/Mark44928
corex update mark      # git pull every cloned fleet repo
```

---

## Template Details

### Next.js (`corex init next`)

**Turbopack & LightningCSS Support:**

When running in Termux, `corex init next` offers optional Turbopack support (the native Rust-based bundler for Next.js). If the glibc toolchain is installed (`corex install npm --turbopack`), you can enable Turbopack for faster dev/build times. The installer also adds platform-specific native bindings for LightningCSS and Tailwind CSS.

**Installed dependencies:**
```json
{
  "dependencies": {
    "axios": "latest",
    "lucide-react": "latest",
    "framer-motion": "latest",
    "sonner": "latest",
    "zod": "latest",
    "react-hook-form": "latest",
    "@hookform/resolvers": "latest",
    "@tanstack/react-query": "latest",
    "zustand": "latest",
    "tailwindcss": "latest"
  },
  "devDependencies": {
    "prettier": "latest",
    "prettier-plugin-tailwindcss": "latest",
    "@next/swc-linux-arm64-gnu": "latest",
    "lightningcss-linux-arm64-gnu": "latest",
    "@tailwindcss/oxide-linux-arm64-gnu": "latest"
  }
}
```

**Configuration:**
- `.prettierrc` with Tailwind CSS plugin
- Structure: `components/`, `lib/`, `hooks/`, `types/`, `config/`, `store/`

---

### React + Vite (`corex init react`)

**Same dependencies as Next.js** (except Next.js-specific configs)

**Configuration:**
- `.prettierrc` with Tailwind CSS plugin
- Structure: `components/`, `lib/`, `hooks/`, `types/`, `config/`, `store/`, `pages/`

---

### Express.js (`corex init express`)

**Dependencies:**
```
express, pg, typeorm, reflect-metadata
jsonwebtoken, cookie-parser, morgan, cors
bcryptjs, helmet, cloudinary, multer
express-rate-limit, tsconfig-paths, zod
```

**devDependencies:**
```
typescript, ts-node-dev, tsconfig-paths, tsc-alias
@types/node, @types/multer, @types/morgan
@types/jsonwebtoken, @types/helmet
@types/express, @types/cors
@types/cookie-parser, @types/bcryptjs
```

**Scripts added:**
```json
{
  "dev": "ts-node-dev --require tsconfig-paths/register --env-file=.env --respawn src/index.ts",
  "build": "tsc && tsc-alias -p tsconfig.json",
  "start": "node dist/index.js",
  "typeorm": "ts-node-dev --require tsconfig-paths/register --env-file=.env ./node_modules/typeorm/cli.js",
  "mg:gen": "npm run typeorm -- migration:generate -d src/database/data-source.ts",
  "mg:create": "npm run typeorm -- migration:create",
  "mg:run": "npm run typeorm -- migration:run -d src/database/data-source.ts",
  "mg:revert": "npm run typeorm -- migration:revert -d src/database/data-source.ts",
  "mg:show": "npm run typeorm -- migration:show -d src/database/data-source.ts"
}
```

**Structure created:**
```
src/
├── app.ts                 # Express configuration
├── index.ts               # Entry point
├── config/
│   └── env.ts            # Environment variables
├── database/
│   ├── data-source.ts    # TypeORM DataSource
│   ├── migrations/
│   └── seeds/
├── entities/
├── controllers/
├── repositories/
├── services/
├── routes/
├── schemas/              # Zod schemas
├── middlewares/
├── types/
└── utils/
```

**Configured files:**
- `tsconfig.json` with paths (`@/*`)
- `.env.example`
- `src/config/env.ts`
- `src/database/data-source.ts` (TypeORM)
- `src/app.ts` (Express with CORS, helmet, rate-limit)
- `src/index.ts`

---

### NestJS (`corex init nest`)

**Dependencies:**
```
@nestjs/typeorm, typeorm, pg
@nestjs/jwt, @nestjs/passport
class-validator, class-transformer
bcryptjs, helmet, cloudinary
```

---

## Language Packages

The `lang` module installs the following programming languages and runtimes via `pkg`:

```bash
corex install lang
```

| Language/Runtime | Package | Description |
|------------------|---------|-------------|
| **Node.js LTS** | `nodejs-lts` | Long-term support release of Node.js |
| **Python** | `python` | Python 3 interpreter |
| **Perl** | `perl` | Perl scripting language |
| **PHP** | `php` | PHP interpreter |
| **Rust** | `rust` | Rust compiler and Cargo |
| **C/C++** | `clang` | LLVM C/C++ compiler |
| **Go** | `golang` | Go programming language |
| **Bun** | `bun` | Bun JavaScript runtime |

---

## Development Tools

The `dev` module installs the following development utilities via `pkg` (or compiled from source where noted):

```bash
corex install dev
```

| Tool | Package | Description |
|------|---------|-------------|
| **GitHub CLI** | `gh` | Official GitHub command-line tool |
| **Wget** | `wget` | File downloader |
| **Curl** | `curl` | HTTP client and transfer tool |
| **LSD** | `lsd` | Modern `ls` replacement with icons and colors |
| **Bat** | `bat` | Modern `cat` replacement with syntax highlighting |
| **Proot** | `proot` | Chroot alternative for user-space |
| **Ncurses Utils** | `ncurses-utils` | Terminal UI manipulation tools |
| **Tmux** | `tmux` | Terminal multiplexer |
| **OpenSSH** | `openssh` | SSH server and client |
| **Cloudflared** | `cloudflared` | Cloudflare Tunnel client |
| **Translate Shell** | `translate-shell` | Command-line translator |
| **html2text** | `html2text` | HTML to plain text converter |
| **jq** | `jq` | Lightweight JSON processor |
| **bc** | `bc` | Arbitrary precision calculator |
| **Tree** | `tree` | Recursive directory listing |
| **Fzf** | `fzf` | Command-line fuzzy finder |
| **ImageMagick** | `imagemagick` | Image manipulation suite |
| **Shfmt** | `shfmt` | Shell script formatter |
| **Make** | `make` | Build automation tool |
| **Udocker** | `udocker` | Run Docker containers without root |
| **SuperFile** | `spf` | Terminal file manager with TUI, themes, and hotkeys |

---

## Node.js Global Modules

The `npm` module installs the following global npm packages:

```bash
corex install npm
```

| Package | Command | Description |
|---------|---------|-------------|
| **TypeScript** | `tsc` | TypeScript compiler |
| **NestJS CLI** | `nest` | NestJS framework CLI |
| **Prettier** | `prettier` | Code formatter |
| **Live Server** | `live-server` | Development server with live reload |
| **Localtunnel** | `lt` | Expose localhost to the internet |
| **Vercel CLI** | `vercel` | Vercel deployment CLI |
| **Markserv** | `markserv` | Markdown live-preview server |
| **PSQL Format** | `psqlformat` | PostgreSQL query formatter |
| **NPM Check Updates** | `ncu` | Find outdated dependencies |
| **Ngrok** | `ngrok` | Secure tunnel to localhost |
| **Turbopack** | `next-turbopack` | Next.js native bundler (requires glibc toolchain) |

**Turbopack Installation:**
```bash
corex install npm --turbopack
```

> **Note:** Turbopack requires the glibc toolchain to run on Termux. When enabled, `corex init next` will configure your project with Turbopack for faster development and build times.

---

## Code Editor

The `editor` module installs **Neovim** with a custom configuration based on [NvChad](https://github.com/DevCoreXOfficial/nvchad-termux).

**Installation:**
```bash
corex install editor
```

**Features:**
- **Neovim** - Fast, extensible code editor
- **NvChad** - Modern Neovim configuration
- **GitHub Copilot** - AI-powered code completion
- **CodeCompanion** - AI chat assistant for code
- **Preconfigured plugins** - LSP, autocomplete, syntax highlighting, file explorer, etc.

**Included languages:**
- TypeScript/JavaScript
- Python
- PHP
- Perl
- Rust
- Lua
- And more...

**For detailed information about the editor configuration, plugins, and usage:**
→ Visit: [https://github.com/DevCoreXOfficial/nvchad-termux](https://github.com/DevCoreXOfficial/nvchad-termux)

---

## UI and Logs

The framework includes a professional logging system with colors, icons, and animations, plus a startup banner with random tips.

### Log Functions

```bash
log_info "Info message"
log_success "Success message"
log_warn "Warning message"
log_error "Error message"
log_debug "Debug message (requires CORE_DEBUG=1)"
```

### Loading Spinner

Hides shell output while running commands:

```bash
LOG_FILE="$CORE_CACHE/install.log"

loading "Installing packages" _install_function

_install_function() {
    pkg install packages -y &>"$LOG_FILE"
}
```

### Separators

```bash
separator              # Single line
separator_double       # Double line
separator_section "Title"  # Centered title with line
```

### Boxes

```bash
box "Title"
box_large "Large title"
box_with_subtitle "Title" "Subtitle"
```

### Interactive Inputs

```bash
# Text input
read_input "Name" VAR_NAME

# Confirmation (y/n)
read_confirm "Continue?" VAR_NAME

# Selection with arrow keys ↑↓
read_select "Environment" VAR_NAME "Dev" "Staging" "Production"

# Hidden input (API keys, tokens, passwords) ●●●
read_secret "Value" VAR_NAME

# Multi-line input (no editor needed)
file=$(read_multiline "# Title")
content=$(cat "$file")
rm -f "$file"
```

### Tables

```bash
table_start "Col1" "Col2" "Col3"
table_row "value1" "value2" "value3"
table_end
```

---

## Banner Tips

Every time you open a new Termux session (or run the banner), CorexTerm shows a random tip to help you discover features you might not know about. Tips cover all modules: installing tools, using `corex brain`, managing databases, voice commands, project initialization, and more.

The tip system:
- Picks a random tip from a pool of 65+ tips on each session
- Never shows the same tip twice in a row
- Covers every module and command in the framework

To refresh the tips pool or customize them, edit `corex/utils/banner.sh`.

---

## Project Structure

```
core-termux/
├── LICENSE
├── README.md
├── assets
│   ├── fonts
│   │   └── font.ttf
│   └── images
│       └── logo.svg
├── core
│   ├── bin
│   │   └── core
│   ├── cli
│   │   ├── commands
│   │   │   ├── --version.sh
│   │   │   ├── brain.sh
│   │   │   ├── env.sh
│   │   │   ├── init.sh
│   │   │   ├── install.sh
│   │   │   ├── list.sh
│   │   │   ├── pg.sh
│   │   │   ├── reinstall.sh
│   │   │   ├── show.sh
│   │   │   ├── uninstall.sh
│   │   │   ├── update.sh
│   │   │   └── voice.sh
│   │   └── core.sh
│   ├── modules
│   │   ├── ai.sh
│   │   ├── auto.sh
│   │   ├── db.sh
│   │   ├── dev.sh
│   │   ├── editor.sh
│   │   ├── lang.sh
│   │   ├── npm.sh
│   │   ├── shell.sh
│   │   └── ui.sh
│   ├── tools
│   │   ├── ai/
│   │   │   ├── all.sh
│   │   │   ├── qwen-code/
│   │   │   │   ├── install.sh
│   │   │   │   └── README.md
│   │   │   ├── claude-code/
│   │   │   │   ├── install.sh
│   │   │   │   ├── bin/claude
│   │   │   │   └── README.md
│   │   │   ├── opencode/
│   │   │   │   ├── install.sh
│   │   │   │   ├── bin/opencode
│   │   │   │   └── README.md
│   │   │   ├── qoder/
│   │   │   │   ├── install.sh
│   │   │   │   ├── bin/qoder
│   │   │   │   ├── helper/qoder_helper.c
│   │   │   │   └── README.md
│   │   │   ├── freebuff/
│   │   │   │   ├── install.sh
│   │   │   │   ├── bin/freebuff
│   │   │   │   ├── helper/freebuff_helper.c
│   │   │   │   └── README.md
│   │   │   ├── keelcode/
│   │   │   │   ├── install.sh
│   │   │   │   ├── bin/keelcode
│   │   │   │   ├── helper/keelcode_helper.c
│   │   │   │   └── README.md
│   │   │   └── ... (13 tools, each with own directory)
│   │   ├── npm/
│   │   ├── lang/
│   │   ├── db/
│   │   │   ├── all.sh
│   │   │   ├── postgresql/
│   │   │   ├── mariadb/
│   │   │   ├── sqlite/
│   │   │   ├── mongodb/
│   │   │   └── redis/
│   │   ├── editor/
│   │   ├── dev/
│   │   ├── shell/
│   │   ├── ui/
│   │   └── auto/
│   └── utils
│       ├── bootstrap.sh
│       ├── banner.sh
│       ├── colors.sh
│       ├── env.sh
│       ├── log.sh
│       └── version.sh
└── install.sh
```

---

## Configuration

### Environment Variables

```bash
export CORE_DEBUG=1    # Enable debug logs
```

### Directories

| Directory | Description |
|-----------|-------------|
| `~/.local/share/core-termux-data` | Persistent tool data (codegraph, engram, nvchad) |
| `~/.cache/core-termux` | Logs and cache |
| `~/.config/core-termux` | User configuration |

### Log Files

All processes save logs to:

```
~/.cache/core-termux/
├── install_lang.log
├── install_db.log
├── install_ai.log
├── install_editor.log
├── install_dev.log
├── install_npm.log
├── install_shell.log
├── install_ui.log
├── install_auto.log
├── postgresql.log
├── last_version_check      # Last update check timestamp
└── new_version             # New version available (if exists)
```

---

## Automatic Updates

The framework checks for updates automatically:

- **Frequency:** Once every 24 hours
- **Impact:** None (runs in background)
- **Notification:** Shown when running `corex` if new version exists

```bash
$ corex

── Update Available ─────────────────────────────────

 New version available: 4.27.1 (current: 4.27.0)

➜ Run: corex update to update
```

To update:

```bash
corex update core
```

---

## ZSH Shell

When installing the `shell` module:

### Installed Plugins

| Plugin | Description |
|--------|-------------|
| powerlevel10k | Modern and fast theme |
| zsh-defer | Deferred plugin loading |
| zsh-autosuggestions | Smart autocompletion |
| zsh-syntax-highlighting | Syntax highlighting |
| zsh-history-substring-search | History search |
| zsh-completions | Additional completions |
| fzf-tab | Fuzzy navigation in completions |
| zsh-you-should-use | Command suggestions |
| zsh-autopair | Auto-close parentheses |
| zsh-better-npm-completion | Better npm completion |

### Persistent Session

The shell saves the current directory and restores it when opening a new session:

```bash
# Session 1
$ cd projects/my-app
$ exit

# Session 2
$ pwd
/data/data/com.termux/files/home/projects/my-app  ← Same directory
```

**Configuration:**
- Saves path to `~/.cache/core-termux/last_dir`
- Automatically restored on startup
- Falls back to `$HOME` if directory doesn't exist

## Usage Examples

### Install specific modules

```bash
corex install db
corex install shell
corex install npm
```

### Install specific tools within a module

```bash
corex list ai                                    # See available AI tools
corex install ai --qwen-code --ollama            # Install only Qwen Code and Ollama
corex install dev --gh --fzf --jq                # Install only gh, fzf, and jq
corex install npm --typescript --prettier        # Install only TypeScript and Prettier
```

### Reinstall

```bash
corex reinstall ai             # Reinstall all AI agents
corex reinstall shell          # Reinstall ZSH + plugins
corex reinstall ai --opencode --ollama  # Reinstall specific tools
```

### Configure Next.js project

```bash
npx create-next-app@latest my-app
cd my-app
corex init next
```

### Manage PostgreSQL

```bash
corex pg init              # First time
corex pg start             # Start
corex pg create mydb       # Create database
corex pg shell             # Open psql
corex pg stop              # Stop
```

### Update

```bash
corex update corex          # Framework only
corex update shell         # ZSH plugins only
corex update ai --qwen-code # Specific AI tool only
```

### Uninstall

```bash
corex uninstall npm        # Remove Node.js modules
corex uninstall ai --ollama   # Remove only Ollama
```

### List available tools

```bash
corex list ai              # List all AI tools and their status
corex list dev             # List all development tools
corex list db              # List all databases
```

---

## Important Notes

1. **Restart Termux:** After installing `shell` or `ui`, restart Termux to apply changes
2. **Permissions:** Ensure you have write permissions in the installation directory
3. **Connection:** Some installations require internet connection
4. **Logs:** Check `~/.cache/core-termux/` if something fails

---

## License

MIT License
