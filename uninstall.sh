#!/bin/bash
set -e

echo "Uninstalling ask-aloud..."

rm -f "$HOME/.claude/hooks/speak_question.sh"

SETTINGS="$HOME/.claude/settings.json"
if [ -f "$SETTINGS" ]; then
  python3 - << 'PYEOF'
import json, os

path = os.path.expanduser("~/.claude/settings.json")
with open(path) as f:
    s = json.load(f)

post_tool = s.get("hooks", {}).get("PostToolUse", [])
before = len(post_tool)
s["hooks"]["PostToolUse"] = [h for h in post_tool if h.get("matcher") != "AskUserQuestion"]

if len(s["hooks"]["PostToolUse"]) < before:
    with open(path, "w") as f:
        json.dump(s, f, indent=2)
    print("Hook removed from ~/.claude/settings.json")
else:
    print("Hook not found in settings.json")
PYEOF
fi

echo "Uninstalled."
