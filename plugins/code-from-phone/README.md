# Code from your phone

A skill that helps you use the coding agent on your own computer (Claude Code, Codex, OpenCode or another terminal agent) from your iPhone or Android phone.

It looks at what you already have, picks the simplest setup that fits, walks you through it one step at a time, and helps fix the usual problems.

## Install

In Claude Code:

```
/plugin install code-from-phone --marketplace WizenPainter/code-from-phone
```

## Try asking

1. "Help me use Claude Code from my phone."
2. "I use Claude Code and Codex on a Linux computer and have an Android phone. What should I use?"
3. "My phone reaches my session at home but times out on the train. Why?"
4. "My Mac falls asleep and my session drops. Fix it."

## What it runs, reads and sends

- To look before it suggests anything, the agent runs a few read-only commands, listed in `skills/code-from-phone/references/check.md`. They show which agents, tmux, Tailscale and SSH are on the computer, and the sleep settings. The plugin contains no scripts or programs.
- The skill has no server, no account and no tracking. It collects no data.
- The agent is told to ask before it installs anything or changes a setting, never to ask for passwords or keys, and never to open a port to the internet.

## If something goes wrong

- **The check says "not found" for something you have:** it may be in an unusual folder. Tell the agent where.
- **The phone can't connect:** ask "why can't my phone connect?" The skill has a table of common causes.
- **A price or feature is out of date:** they were checked on 25 December 2026. Please open an issue.

Help: https://github.com/WizenPainter/code-from-phone/issues or support@sshai.co

## Who made it

sshai, which also makes an iPhone app for coding agents. The app isn't released yet. The skill doesn't need it, lists it as one option among several, and suggests official and free tools when they fit better. Not made or endorsed by Anthropic, OpenAI or the other makers it names.

MIT licence.
