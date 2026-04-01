#!/bin/bash
# PostToolUse hook: Warn when custom UI components are created that duplicate HeroUI/shadcn.

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null)

[[ -z "$FILE_PATH" ]] && exit 0
[[ ! "$FILE_PATH" =~ \.tsx$ ]] && exit 0
[[ "$FILE_PATH" =~ \.(test|spec|stories)\.tsx$ ]] && exit 0
[[ "$FILE_PATH" =~ node_modules ]] && exit 0
[[ ! -f "$FILE_PATH" ]] && exit 0

PRIMITIVES="Button|Modal|Card|Input|Select|Dialog|Table|Tabs|Dropdown|Navbar"

COMPONENT_HITS=$(grep -nE "export\s+(default\s+)?function\s+($PRIMITIVES)\b|export\s+const\s+($PRIMITIVES)\b" "$FILE_PATH" 2>/dev/null)

if [[ -n "$COMPONENT_HITS" ]]; then
  USES_HEROUI=$(grep -c "@heroui/" "$FILE_PATH" 2>/dev/null)
  USES_SHADCN=$(grep -cE "@/components/ui/|from ['\"]@shadcn" "$FILE_PATH" 2>/dev/null)

  if [[ "$USES_HEROUI" -eq 0 ]] && [[ "$USES_SHADCN" -eq 0 ]]; then
    echo "[TYTOS] Custom UI component detected in $FILE_PATH:" >&2
    echo "$COMPONENT_HITS" >&2
    echo "Use @heroui/react or shadcn/ui instead. See AGENTS.md anti-pattern #4." >&2
  fi
fi

exit 0
