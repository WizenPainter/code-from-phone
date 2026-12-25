# Code from your phone

A free skill that helps you use the coding agent on your own computer from your phone. It works with Claude Code, Codex, OpenCode and other agents that run in a terminal.

It looks at what you already have, picks the simplest setup that fits, walks you through it one step at a time, and fixes the usual problems: dropped connections, a sleeping computer, sessions that disappear, missing alerts.

## Install

Claude Code:

```
claude plugin marketplace add WizenPainter/code-from-phone
claude plugin install code-from-phone@code-from-phone
```

Codex:

```
codex plugin marketplace add WizenPainter/code-from-phone
```

Then install it from the plugin list.

Other agents:

```
npx skills add WizenPainter/code-from-phone
```

Then ask: **"Help me use my coding agent from my phone."**

## What it does on your computer

- To look first, the agent runs a few [read-only commands](plugins/code-from-phone/skills/code-from-phone/references/check.md). There are no scripts or programs in the plugin.
- The agent is told to ask before installing anything or changing a setting.
- It never opens a port to the internet or asks for a password.

## Who made it

[sshai](https://www.sshai.co), an iPhone app for coding agents that isn't released yet. The skill works without it, and suggests the official apps and free tools first when they fit better.

Prices and features of other apps were checked on 25 December 2026. If something changed, open an issue.

MIT licence.
