# MacBook Pro Inventory Report - Plan

## Context
You're preparing to migrate to a new MacBook Pro and want a comprehensive, human-readable inventory report to decide what to keep, migrate, or leave behind. This is also an opportunity to modernize — upgrade outdated tools, drop unused software, and start fresh where it makes sense.

**Chezmoi note:** A chezmoi repo exists at `~/.local/share/chezmoi/mi_casa/` (73 managed files) but is **stale** from the last migration. The `~/Private/Productivity/dotfiles` repo is similarly outdated. Both are inventory items, not migration solutions.

## What I'll Create
A **shell script** (`~/inventory-report.sh`) that generates a **Markdown report** (`~/MacBook-Inventory-Report.md`) with inventory, recommendations, and modernization suggestions.

## Report Sections

### 1. System Overview
- macOS version, hardware, disk usage summary
- Top-level ~ breakdown by folder with sizes
- Cloud-synced folders (Dropbox, Google Drive) — auto-sync, no action needed

### 2. Applications (54 installed)
- Full list from `/Applications` with sizes
- Notes which are available via `brew install --cask` (easy to reinstall)
- **Modernize:** Flag apps that have been superseded or have better alternatives (e.g., Authy → 1Password TOTP, Kitematic → Docker Desktop, etc.)
- **Decision helper:** Most reinstallable; flag any with significant local state

### 3. Dev Environment
- **Homebrew:** Full formula/cask list grouped by purpose
- **Shell:** Fish config, oh-my-fish, 40+ custom functions
- **Runtimes with modernization notes:**
  - Go 1.14 → recommend Go 1.24 (10 major versions behind)
  - Node via FNM with versions 10.x, 12.x → all EOL, recommend latest LTS (22.x)
  - Java 12 (OpenJDK) → EOL, recommend 21 LTS or 23
  - Python 3.14 — already current
  - Ruby 2.6 system / 2.7 Homebrew → both EOL, recommend 3.3+
  - Rust via Homebrew cargo — consider rustup for proper version management
- **Chezmoi drift:** Compare what chezmoi tracks vs. current state — identify what to update before next migration
- **Global packages:** npm, pip, gem — list what's installed, flag outdated
- **Decision helper:** `brew bundle dump` captures current state; consider switching to mise/asdf for unified runtime management instead of separate version managers

### 4. Projects & Code (~28 GB across 70+ repos)
- **~/Projects/** (20 GB) — repos grouped by subfolder, size, remote URL, dirty/clean
- **~/GitHub/** (804 MB) — 51 repos
- **~/Private/** (6.7 GB) — personal projects
- **JetBrains project dirs** — WebstormProjects, PycharmProjects, GolandProjects, PhpstormProjects
- **CRITICAL**: Unpushed/uncommitted work flagged prominently
  - SOW-2002 infra repos: 448 + 365 + 360 unpushed commits
  - su-methane-reconcile-backend: 13 unpushed commits
  - ~10 repos with uncommitted changes
- **Modernize:** Flag repos with very old last-commit dates as potentially abandoned; note if any use deprecated frameworks/tools
- **Decision helper:** Clean repos = re-clone on demand; dirty repos = must push/commit before migration

### 5. Documents, Desktop & Downloads (~5.4 GB)
- **~/Documents/** (445 MB) — files listed with sizes
- **~/Desktop/** (331 MB) — files listed
- **~/Downloads/** (4.6 GB) — sorted by size, flagging files >1 year old
- **Decision helper:** Downloads usually reproducible; Documents/Desktop may have unique files worth keeping

### 6. Media & Creative Assets
- ~/Pictures (291 MB), ~/Music (20 MB), ~/Movies (336 KB)
- Creative app data in ~/Library/Application Support (Adobe, etc.)
- **Decision helper:** Note what's synced to iCloud Photos vs. local-only

### 7. Credentials & Secrets (Security Audit)
- AWS credential CSVs in ~/Downloads (7 files — cleanup!)
- .env files in projects (list locations)
- PEM keys in Private/ and Projects/
- npm token in ~/.npmrc, Docker ECR credentials
- SSH keys in ~/.ssh/
- **Modernize:** Recommend 1Password SSH agent instead of raw key files; suggest AWS SSO/IAM Identity Center instead of static CSV credentials
- **Decision helper:** Fresh start — rotate credentials, generate new SSH keys, don't carry old secrets forward

## Script Design

The script will:
1. Be a single Bash script (~350 lines), **read-only** — no modifications to the system
2. Output well-formatted Markdown with tables, headers, and inline recommendations
3. Use `du`, `ls`, `brew`, `git`, `find` to gather data
4. Take ~2-3 minutes to run (mostly git repo scanning)
5. No dependencies beyond standard macOS tools + Homebrew + git
6. Include a "Modernization Recommendations" summary at the end collecting all upgrade suggestions

## Verification
- Run `bash ~/inventory-report.sh`
- Open `~/MacBook-Inventory-Report.md` in any Markdown viewer
- Check all sections populated
- Priority review: unpushed work, credentials, modernization recommendations

## Files
- **Create**: `~/inventory-report.sh`
- **Output**: `~/MacBook-Inventory-Report.md`
