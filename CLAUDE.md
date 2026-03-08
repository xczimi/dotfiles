# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Fish shell dotfiles repository. Configuration is entirely in the `fish/` directory and is meant to be symlinked or copied to `~/.config/fish/`.

## Key Dependencies

- **Fisher** (v3.2.7) — Fish plugin manager, bundled in `fish/functions/fisher.fish`. Plugins listed in `fish/fishfile`.
- **Oh My Fish (OMF)** — Plugin/theme framework, bootstrapped in `config.fish` and initialized via `fish/conf.d/omf.fish`.
- **SCMPuff** — External binary (`scmpuff`) that provides numbered file shortcuts for git. Must be installed separately. The Fish integration is the plugin `arbelt/fish-plugin-scmpuff` (declared in `fishfile`) with config in `fish/conf.d/scmpuff.fish` and helper functions in `fish/functions/scmpuff_*.fish`.
- **Hub** — Optional GitHub CLI; if present, SCMPuff uses it instead of plain `git`.

## Architecture

`fish/config.fish` is the entrypoint. It auto-installs Fisher and OMF if missing. After that:

- `fish/conf.d/*.fish` — Sourced automatically by Fish on startup (alphabetical order). `omf.fish` loads OMF; `scmpuff.fish` wraps the `git` command with SCMPuff expansion and defines aliases (`gs`, `ga`, `gd`, `gl`, `gco`, `grs`).
- `fish/functions/*.fish` — Lazy-loaded functions (loaded on first call). Includes the custom prompt (`fish_prompt.fish`), Fisher itself, and SCMPuff helpers.
- `fish/completions/*.fish` — Tab-completion definitions (Fisher completions).
- `fish/fish_variables` — Fish universal variables (color scheme, key bindings, greeting). Auto-managed by Fish; edit with `set -U` commands rather than by hand.

## Git Aliases (from SCMPuff config)

The `git` command is wrapped to expand SCMPuff numbered shortcuts. Aliases defined:
- `gs` → `scmpuff_status` (numbered git status)
- `ga` → `git add`, `gd` → `git diff`, `gl` → `git log`, `gco` → `git checkout`, `grs` → `git reset`

## Conventions

- No build system, tests, or linting — this is a pure configuration repo.
- Fish shell syntax: use `set` for variables, `function`/`end` blocks, `test` instead of `[`, `string` builtins instead of sed/awk where possible.
