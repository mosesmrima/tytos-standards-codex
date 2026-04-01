#!/bin/bash
# PreToolUse hook: Block installation of forbidden auth packages.
# Exit code 0 with permissionDecision=deny blocks the command.

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

[[ -z "$COMMAND" ]] && exit 0

# Check if command is installing a forbidden package
FORBIDDEN="next-auth|@auth/|jsonwebtoken|passport|jose"

if echo "$COMMAND" | grep -qE "(npm install|bun add|pnpm add|yarn add).*($FORBIDDEN)"; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"[TYTOS] Blocked: This package is not in the approved tech stack. Use @supabase/ssr for auth. See AGENTS.md anti-pattern #3."}}'
  exit 0
fi

exit 0
