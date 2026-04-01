#!/bin/bash
# PostToolUse hook: Warn when INSERT INTO statements appear in migration files.

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null)

[[ -z "$FILE_PATH" ]] && exit 0
[[ ! "$FILE_PATH" =~ migrations/.*\.sql$ ]] && exit 0
[[ ! -f "$FILE_PATH" ]] && exit 0

INSERT_HITS=$(grep -nE 'INSERT\s+INTO' "$FILE_PATH" 2>/dev/null)
if [[ -n "$INSERT_HITS" ]]; then
  echo "[TYTOS] Seed data detected in migration file $FILE_PATH:" >&2
  echo "$INSERT_HITS" >&2
  echo "Migrations are for schema changes only. Move seed data to prisma/seed.ts. See AGENTS.md anti-pattern #2." >&2
fi

exit 0
