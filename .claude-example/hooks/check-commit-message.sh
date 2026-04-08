#!/bin/bash
# PreToolUse hook: checks Bash commands for git commit with forbidden co-authored trailers

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

# Only check git commit commands
if ! echo "$COMMAND" | grep -qi 'git commit'; then
  exit 0
fi

# Check for co-authored-by patterns (case insensitive)
if echo "$COMMAND" | grep -qi 'co-authored-by'; then
  echo "Blocked: commit message contains 'Co-Authored-By' trailer. Remove any AI attribution from the commit message." >&2
  exit 2
fi

# Also check for common variations
if echo "$COMMAND" | grep -qi 'co-authored\|coauthored\|authored.*claude\|authored.*anthropic'; then
  echo "Blocked: commit message contains AI attribution. Remove any co-authorship trailers." >&2
  exit 2
fi

exit 0
