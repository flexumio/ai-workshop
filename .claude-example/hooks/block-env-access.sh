#!/bin/bash
# PreToolUse hook: blocks reading or modifying .env files and secrets

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name')

# Extract file path based on tool type
case "$TOOL_NAME" in
  Read|Write|Edit)
    FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path')
    ;;
  *)
    exit 0
    ;;
esac

# Skip if no file path
if [ -z "$FILE_PATH" ] || [ "$FILE_PATH" = "null" ]; then
  exit 0
fi

# Get basename for pattern matching
BASENAME=$(basename "$FILE_PATH")

# Block .env files and secrets config files
case "$BASENAME" in
  .env|.env.*|*.env|secrets.config.json|secrets.frontend.config.json|secrets.publishing.config.json)
    echo "Blocked: access to environment/secrets file '$BASENAME' is not allowed" >&2
    exit 2
    ;;
esac

exit 0
