#!/bin/bash
# PostToolUse hook: runs prettier on modified files after Write or Edit

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path')

# Skip if no file path
if [ -z "$FILE_PATH" ] || [ "$FILE_PATH" = "null" ]; then
  exit 0
fi

# Only format file types that prettier handles
case "$FILE_PATH" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css|*.scss|*.md|*.html)
    npx prettier --write "$FILE_PATH" 2>/dev/null
    ;;
esac

exit 0
