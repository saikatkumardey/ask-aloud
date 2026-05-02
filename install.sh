#!/bin/bash
set -e

# macOS only
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ask-aloud is macOS only (requires the 'say' command)."
  exit 1
fi

# Check jq dependency
if ! command -v jq &>/dev/null; then
  echo "jq is required. Install with: brew install jq"
  exit 1
fi

echo "Installing ask-aloud..."

# Create hooks directory
mkdir -p "$HOME/.claude/hooks"

# Write hook script
curl -fsSL https://raw.githubusercontent.com/saikatkumardey/ask-aloud/main/hooks/speak_question.sh \
  -o "$HOME/.claude/hooks/speak_question.sh"
chmod +x "$HOME/.claude/hooks/speak_question.sh"

# Patch ~/.claude/settings.json
SETTINGS="$HOME/.claude/settings.json"
[ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"

python3 - << 'PYEOF'
import json, os

path = os.path.expanduser("~/.claude/settings.json")
with open(path) as f:
    s = json.load(f)

hook = {
    "matcher": "AskUserQuestion",
    "hooks": [{"type": "command", "command": "~/.claude/hooks/speak_question.sh"}]
}

post_tool = s.setdefault("hooks", {}).setdefault("PostToolUse", [])
if not any(h.get("matcher") == "AskUserQuestion" for h in post_tool):
    post_tool.append(hook)
    with open(path, "w") as f:
        json.dump(s, f, indent=2)
    print("Hook registered in ~/.claude/settings.json")
else:
    print("Already installed.")
PYEOF

echo ""
echo "Done. Claude will now speak questions aloud using your Mac's voice."
echo ""
echo "To use Siri's voice: System Settings > Accessibility > Spoken Content > System Voice > Siri"
echo "To uninstall: curl -fsSL https://raw.githubusercontent.com/saikatkumardey/ask-aloud/main/uninstall.sh | bash"
