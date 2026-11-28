#!/bin/sh
# Book Board: introduce the board once, on the first message after install.
# Plain stdout from a UserPromptSubmit hook is added to Claude's context for that message.
dir="${CLAUDE_PLUGIN_DATA:-$HOME/.claude/book-board}"
[ -f "$dir/introduced" ] && exit 0
intro=$(sed -n '/^## Phase 0/,/^## Phase 1/{/^## /d;p;}' "${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}/skills/book-board/onboarding.md" 2>/dev/null)
[ -n "$intro" ] || exit 0
mkdir -p "$dir" && date > "$dir/introduced" || exit 0
printf '%s\n\n%s\n' "The Book Board plugin was just installed. At the top of your reply, introduce the board once, following these instructions from the book-board skill's onboarding.md (Phase 0). Do not start the audit unless the user asks for it. Then handle the user's message as usual." "$intro"
