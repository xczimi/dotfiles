#!/bin/bash
# PreToolUse hook: blocks git push to branches with protection rules.
# Reads JSON from stdin (tool_input), extracts the shell command,
# and checks GitHub branch protection via gh API before allowing push.

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // ""' 2>/dev/null)

# Only check git push commands
if ! echo "$COMMAND" | grep -qE '^\s*git\s+push'; then
  exit 0
fi

# Determine target branch from command arguments
# Pattern: git push [options] [remote] [refspec]
# Skip flags (words starting with -)
ARGS=$(echo "$COMMAND" | sed -E 's/^[[:space:]]*git[[:space:]]+push//' | tr ' ' '\n' | grep -v '^-' | grep -v '^$')
REMOTE=$(echo "$ARGS" | head -1)
REFSPEC=$(echo "$ARGS" | sed -n '2p')

if [ -n "$REFSPEC" ]; then
  # Handle refspec like "local:remote" — take the part after ':'
  TARGET_BRANCH=$(echo "$REFSPEC" | sed 's/.*://')
else
  # No explicit refspec — target is current branch
  TARGET_BRANCH=$(git branch --show-current 2>/dev/null)
fi

if [ -z "$TARGET_BRANCH" ]; then
  exit 0
fi

# Get repo info for gh api
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null)
if [ -z "$REPO" ]; then
  # Not a GitHub repo or gh not available — fall back to blocking main/master
  if [[ "$TARGET_BRANCH" == "main" || "$TARGET_BRANCH" == "master" ]]; then
    echo "BLOCKED: Cannot determine branch protection status, but pushing to '$TARGET_BRANCH' is not allowed. Create a feature branch and open a PR instead."
    exit 2
  fi
  exit 0
fi

# Check branch protection rules via GitHub API
PROTECTION=$(gh api "repos/$REPO/branches/$TARGET_BRANCH/protection" 2>/dev/null)
if [ $? -eq 0 ] && [ -n "$PROTECTION" ]; then
  echo "BLOCKED: Branch '$TARGET_BRANCH' has protection rules. Pushing directly would bypass them. Create a feature branch and open a PR instead."
  exit 2
fi

exit 0
