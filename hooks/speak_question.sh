#!/bin/bash
# ask-aloud: speaks Claude's question aloud using macOS TTS
INPUT=$(cat)
QUESTION=$(echo "$INPUT" | jq -r '.tool_input.question // empty')

if [ -n "$QUESTION" ]; then
  # Use Siri voice if available, fall back to system default
  if say -v "Siri" "" 2>/dev/null; then
    say -v "Siri" "$QUESTION" &
  else
    say "$QUESTION" &
  fi
fi
