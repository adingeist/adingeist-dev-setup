#!/bin/bash

# Detect branch
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
symbol=""

# Detect status
status=$(git status --porcelain)

# Count types
modified=$(git status --porcelain | grep -E ' M ' | wc -l | tr -d ' ')
staged=$(git status --porcelain | grep -E 'M ' | wc -l | tr -d ' ')
untracked=$(git status --porcelain | grep '^??' | wc -l | tr -d ' ')
stashed=$(git stash list | wc -l | tr -d ' ')

# Build status segment
status_text=""
[[ $staged -gt 0 ]] && status_text+=" +$staged"
[[ $modified -gt 0 ]] && status_text+=" ~$modified"
[[ $untracked -gt 0 ]] && status_text+=" ?$untracked"
[[ $stashed -gt 0 ]] && status_text+=" ⍟$stashed"

# Colors (green vs yellow) are handled in starship.toml via custom.git_clean and custom.git_dirty.
# This script only prints the content segment for the git pill.

echo "$symbol $branch$status_text"
