# AGENTS.md — CorexTerm

CorexTerm is a **deep fork of CoreTermux** (DevCoreXOfficial/core-termux) that rebrands the `core` CLI to **`corex`** and adds the Mark44928 fleet, Muse Code, and more tools. It is a modular dev environment for **Termux (Android) + Linux**.

## What this repo is

A modular `corex` CLI that installs and manages dev tools (languages, databases, AI agents, editors, shell, automation) on Termux and Linux. The `corex` command is a **symlink** at `$PREFIX/bin/corex` → `core/bin/core` (the dispatcher).

## Repo layout

```
core/
  bin/core              # dispatcher (invoked via the corex symlink)
  cli/core.sh           # core_main + core_help (banner, usage)
  cli/commands/         # one <cmd>.sh per command (install, list, fleet, ...)
  modules/              # install_<module>.sh (dev, db, lang, npm, ai, mark, ...)
  tools/<module>/all.sh # TOOLS_PACKAGES list + per-tool install.sh
  utils/                # log, colors, env, banner, etc.
install.sh              # installer (creates the corex symlink, banner)
index.html              # GitHub Pages homepage
```

## The corex command

- Installed as a symlink: `ln -sf core/bin/core $PREFIX/bin/corex`.
- `corex <command>` dispatches to `core/cli/commands/<command>.sh` (`<command>_main`).
- `corex` (no args) prints help (banner = `◈ CODEXTERM ◈`).
- Key commands: `corex install <module>`, `corex list`, `corex update`, `corex uninstall`, `corex fleet`, `corex install mark`, `corex install ai --muse-code`.

## Modules

`core/modules/<name>.sh` defines `install_<name>`. `core/tools/<name>/all.sh` holds `TOOLS_PACKAGES` (the `pkg` packages) and sources each tool's `install.sh`. To add a tool: add its package name to `TOOLS_PACKAGES` (and a `list_item` in the module for display).

Current modules: `lang`, `db`, `ai`, `editor`, `dev`, `npm`, `shell`, `ui`, `auto`, `mark`.

## Fork additions (Mark44928)

- `corex fleet` — catalogue of the 19-repo Mark44928 family (`core/cli/commands/fleet.sh`).
- `corex install mark` — clone the fleet into `~/Mark44928` (`core/modules/mark.sh`).
- `corex install ai --muse-code` — Meta's Muse Code, proot-patched `.deb` (dynamic latest release) for Android's SIGSYS (`core/tools/ai/muse-code/install.sh`).

## Invariants

- **Termux first, Linux too.** No FHS paths, no root tooling. Shebangs: `#!/data/data/com.termux/files/usr/bin/env bash`. Inject `TMPDIR=/data/data/com.termux/files/usr/tmp`.
- **Generated/installed files** live under `$PREFIX`, `$HOME/.config/corex` (config), `$HOME/.cache/corex` (cache). The data dir is `core-termux` (internal, do not rename — paths depend on it).
- **The command is `corex`**, not `core` (avoids conflict with upstream). Display name is **CorexTerm / CODEXTERM**; lowercase `core-termux` remains only in paths/URLs.
- **Muse Code** must stay proot-wrapped (the musl binary hits SIGSYS on Android without it).

## Gates

- `bash -n <file>` on every edited shell file (syntax).
- No build step; the installer is the only "build".
- After edits, verify the dispatcher still resolves: `bash -n core/cli/core.sh && bash -n install.sh`.

## Adding a tool (quick)

1. Add the package name to `core/tools/<module>/all.sh` `TOOLS_PACKAGES`.
2. Add a `list_item` in `core/modules/<module>.sh` for display.
3. `bash -n` both files, commit, push.

## Adding a command (quick)

1. Create `core/cli/commands/<cmd>.sh` with `<cmd>_main()`.
2. Register in `core/cli/core.sh` `core_help` (and the relevant module list).
3. `bash -n`, commit, push.