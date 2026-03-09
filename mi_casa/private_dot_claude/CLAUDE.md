# User Preferences

## GitHub Access

Always use `gh` CLI for GitHub operations instead of direct API calls or web URLs. This includes:
- Creating and managing pull requests (`gh pr`)
- Managing issues (`gh issue`)
- Viewing repository information (`gh repo`)
- Working with GitHub Actions (`gh run`, `gh workflow`)
- Accessing GitHub API (`gh api`)

## Branch Protection

Never bypass branch protection rules. If a push would bypass required pull request reviews,
status checks, or any other branch protection rule, do not push. Always create a feature
branch and open a PR instead. This applies to ALL branches, not just main/master.

## JSON Parsing

Always use `jq` for JSON parsing in shell commands and scripts. Do not use `python3 -c` with `json` module.