# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal fish shell functions directory containing ~120 custom functions for shell aliases, git workflows, AWS operations, and project-specific automation. The functions are used alongside the Tide prompt theme and Fisher plugin manager.

## Function File Format

Each `.fish` file defines one or more functions. Fish shell auto-loads functions from this directory when invoked by name.

```fish
function name --wraps='original command' --description 'description'
    original_command $argv
end
```

Use `--wraps` for aliases to inherit completions from the wrapped command.

## Key Function Groups

### ford* - Multi-Repository Operations (ford.fish)
Executes commands across multiple git repositories in subdirectories:
- `ford <regex> <command>` - Run command in repos matching regex at depth 1
- `ford2` / `ford2f` - Same at depth 2
- `fordb <branch-regex> <command>` - Run only in repos on matching branches
- `fordl <file> <command>` - Run in repos listed in a file
- `fordgs <group> <command>` - Create symlink group of repos where command succeeds
- `fordg <group> <command>` - Run command in a previously created group

### Git Aliases (g*.fish)
Short aliases for common git operations: `gfa` (fetch --all --prune), `gco`, `gs`, `gd`, `ga`, `gll`, `gmain`, `gmaster`

### GitHub CLI (gh*.fish)
`gh run list` wrappers: `ghrl`, `ghrlb`, `ghrlbb`, `ghrlbr`, `ghrw`, `ghw`

### AWS/SensorUp (su-*.fish, sls-*.fish, aws*.fish)
Project-specific functions for Terraform plans, serverless config, and AWS profile switching.

### Navigation (cd*.fish)
`cdc` - cd to components directory, `cdr` - resolve symlinks and cd

## Installed Plugins

Managed via Fisher (`fish_plugins` file):
- **jorgebucaran/fisher** - Plugin manager
- **xczimi/fish-plugin-scmpuff** - Git status shortcuts
- **IlanCosman/tide@v5** - Prompt theme (files prefixed with `_tide_`)
- **edc/bass** - Run bash scripts in fish (`bass.fish`, `__bass.py`)

## Adding New Functions

1. Create `functionname.fish` in this directory
2. Function name must match filename
3. For simple aliases, use `funcsave` from interactive shell:
   ```fish
   function myalias; original_command $argv; end
   funcsave myalias
   ```

## Testing Functions

```fish
source ./functionname.fish    # Reload function
functionname --help           # If --wraps is set, shows wrapped command help
```
