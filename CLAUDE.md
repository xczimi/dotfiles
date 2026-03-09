# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Chezmoi-managed dotfiles repository for Fish shell, macOS tooling, and Claude Code config across 3 machines:
- **calgary** — SensorUp work laptop (`domain: sensorup`)
- **vancouver** — Personal laptop (`domain: personal`)
- **toledo** — Old work laptop, transitioning to personal (`domain: personal`)

Deployed to the home directory via `chezmoi apply`.

## Chezmoi Structure

- **`.chezmoiroot`** — Points to `mi_casa/` as the chezmoi source directory.
- **`mi_casa/`** — The source state. Chezmoi naming conventions:
  - `dot_` prefix → `.` in target (e.g., `dot_gitconfig.tmpl` → `~/.gitconfig`)
  - `private_` prefix → restricted file permissions
  - `executable_` prefix → executable permissions
  - `.tmpl` suffix → processed as Go templates before deployment
- **`mi_casa/.chezmoi.yaml.tmpl`** — Config template. Detects machine via `scutil --get ComputerName` and sets template data (`city`, `domain`, `email`, `name`, `op_account`).
- **`mi_casa/.chezmoiignore`** — OS-conditional and domain-conditional ignore rules.

## Multi-Machine Config

Machine differentiation is driven by the `domain` template variable. To add a new machine, add an entry to the `$machines` dict in `.chezmoi.yaml.tmpl`.

Domain-conditional content:
- **`dot_Brewfile.tmpl`** — SensorUp packages (packer, tflint) only on `sensorup` domain
- **`dot_aws/private_config.tmpl`** — SensorUp AWS profiles only on `sensorup` domain
- **`.chezmoiignore`** — SensorUp fish functions (`su-*`, `ecr-*`, `sls-*`, `mf*`, etc.) only on `sensorup` domain
- **`dot_gitconfig.tmpl`** — Email/name templated from machine config; `includeIf` for `~/Private/` overrides email for personal repos
- **`private_dot_claude/settings.json.tmpl`** — SensorUp Claude plugin only on `sensorup` domain

## Fish Shell Configuration

The Fish config lives at `mi_casa/private_dot_config/private_fish/`:

- **`config.fish.tmpl`** — Entrypoint. Sets up PATH via `fish_add_path`, direnv/asdf integration, starship prompt, zoxide.
- **`conf.d/scmpuff.fish`** — SCMPuff git wrapper (wraps `git` command with numbered file shortcuts).
- **`conf.d/omf.fish`** — Oh My Fish bootstrap.
- **`fish_plugins`** — Fisher plugin list: fisher, scmpuff, bass.
- **`private_functions/*.fish`** — ~120 lazy-loaded functions including:
  - Git: `ga`, `gd`, `gs`, `gco`, `gfa`, `gll`, `gpr`, `grh`, `gmain`, `gmp`, `gma`, `gmc`, `gra`, `grc`, etc.
  - GitHub CLI: `ghrl`, `ghrlb`, `ghrlbb`, `ghrlbr`, `ghrw`, `ghw`
  - Claude wrappers: `cl-commit-staged`, `cl-new-pr`
  - AWS: `awsp`, `awsp0`, `awssso`, `awswho`, `sso`
  - Multi-repo ops: `ford`, `git-report`
  - Utilities: `bkp`, `dotenv`, `cdr`, `stree`, `taskmux-start`, `yjq`
  - SensorUp-only (conditional): `su-*`, `sls-*`, `ecr-*`, `mf*`, etc.

## Claude Code Configuration

Managed at `mi_casa/private_dot_claude/`:

- **`CLAUDE.md`** — Global Claude Code instructions (gh usage, branch protection, jq preference)
- **`settings.json.tmpl`** — Plugins, hooks config, statusline, effort level. SensorUp plugin conditional.
- **`hooks/executable_block-push-to-protected.sh`** — PreToolUse hook that checks GitHub branch protection before allowing `git push`
- **`executable_statusline-command.sh`** — Custom status line showing user@host, git branch/describe, agent name, vim mode, context %

## Key Dependencies

- **chezmoi** — Dotfile manager. All deployment goes through `chezmoi apply`.
- **starship** — Cross-shell prompt, configured via `~/.config/starship.toml`.
- **SCMPuff** — Numbered file shortcuts for git. Wraps `git` via `conf.d/scmpuff.fish`.
- **Fisher** — Fish plugin manager (`fish_plugins` file).
- **fnm** — Fast Node Manager (via `conf.d/fnm.fish`).
- **tenv** — Terraform version manager.
- **uv** — Python package/version manager.
- **direnv** — Per-directory environment variables.
- **1Password CLI** — Secrets (SSH key, AWS credentials) fetched via `onepasswordDocument`.
- **Homebrew** — `dot_Brewfile.tmpl` defines system packages.

## Usage

```fish
chezmoi apply        # deploy dotfiles to ~
chezmoi diff         # preview what would change
chezmoi edit <file>  # edit a source file, then apply
chezmoi add <file>   # add a new file from ~ into the source state
chezmoi data         # show template data (city, domain, email, etc.)
```

## Conventions

- No build system, tests, or linting — this is a pure configuration repo.
- Fish shell syntax: use `set` for variables, `function`/`end` blocks, `test` instead of `[`, `string` builtins instead of sed/awk where possible.
- Git aliases are functions (not abbreviations) because they go through the scmpuff `git` wrapper.
- Template data comes from `.chezmoi.yaml.tmpl` — secrets use 1Password CLI, never plain text.
- When adding new dotfiles, use appropriate chezmoi prefixes (`dot_`, `private_`, `executable_`, `.tmpl`).
- SensorUp-specific files should be guarded by `{{ if eq .domain "sensorup" }}` or `.chezmoiignore`.
