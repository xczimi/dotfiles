#!/bin/bash

# Read JSON input from stdin
input=$(cat)

# Extract values from JSON
cwd=$(echo "$input" | jq -r '.workspace.current_dir')
model=$(echo "$input" | jq -r '.model.display_name')
context_remaining=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')
vim_mode=$(echo "$input" | jq -r '.vim.mode // empty')
agent_name=$(echo "$input" | jq -r '.agent.name // empty')

# Get user and hostname
user=$(whoami)
host=$(hostname -s)

# Get git info
git_branch=""
git_status=""
git_desc=""
if git -C "$cwd" rev-parse --git-dir > /dev/null 2>&1; then
    git_branch=$(git -C "$cwd" branch --show-current 2>/dev/null || git -C "$cwd" rev-parse --short HEAD 2>/dev/null)
    git_desc=$(git -C "$cwd" describe --tags --always 2>/dev/null)
    if ! git -C "$cwd" diff --quiet 2>/dev/null || ! git -C "$cwd" diff --cached --quiet 2>/dev/null; then
        git_status="*"
    fi
fi

# Build status line
output=""

# User@host
output+=$(printf "\033[32m%s\033[0m" "$user")
output+="@"
output+=$(printf "\033[36m%s\033[0m" "$host")
output+=" "

# Current directory
short_pwd=$(echo "$cwd" | sed "s|^$HOME|~|")
output+=$(printf "\033[34m%s\033[0m" "$short_pwd")
output+=" "

# Git branch + describe
if [ -n "$git_branch" ]; then
    if [ -n "$git_desc" ] && [ "$git_desc" != "$git_branch" ]; then
        output+=$(printf "\033[35m(%s%s \033[33m%s\033[35m)\033[0m" "$git_branch" "$git_status" "$git_desc")
    else
        output+=$(printf "\033[35m(%s%s)\033[0m" "$git_branch" "$git_status")
    fi
    output+=" "
fi

# Agent name
if [ -n "$agent_name" ]; then
    output+=$(printf "\033[95m{%s}\033[0m" "$agent_name")
    output+=" "
fi

# Vim mode
if [ -n "$vim_mode" ]; then
    if [ "$vim_mode" = "NORMAL" ]; then
        output+=$(printf "\033[31m[N]\033[0m ")
    else
        output+=$(printf "\033[32m[I]\033[0m ")
    fi
fi

# Context remaining (color-coded)
if [ -n "$context_remaining" ]; then
    if (( $(echo "$context_remaining < 20" | bc -l 2>/dev/null || echo 0) )); then
        color="\033[31m"
    elif (( $(echo "$context_remaining < 50" | bc -l 2>/dev/null || echo 0) )); then
        color="\033[33m"
    else
        color="\033[32m"
    fi
    output+=$(printf "${color}[%.0f%%]\033[0m" "$context_remaining")
fi

echo -n "$output"
