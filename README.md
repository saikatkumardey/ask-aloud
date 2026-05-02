# ask-aloud

A Claude Code hook that speaks questions aloud using macOS Siri voice.

When Claude calls the `AskUserQuestion` tool, this hook fires automatically and reads the question out loud — so you don't have to keep watching the screen.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/saikatkumardey/ask-aloud/main/install.sh | bash
```

## How it works

1. Claude Code fires a `PostToolUse` hook whenever it calls `AskUserQuestion`
2. The hook script receives the tool input as JSON and extracts the `question` field using `jq`
3. The question is piped to macOS `say`, using the Siri voice if available, otherwise the system default

## Siri voice setup

To use Siri's voice: **System Settings > Accessibility > Spoken Content > System Voice > Siri**

Choose your preferred Siri voice variant from the dropdown.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/saikatkumardey/ask-aloud/main/uninstall.sh | bash
```

## Requirements

- macOS (uses the built-in `say` command)
- [jq](https://jqlang.github.io/jq/) — install with `brew install jq`
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
