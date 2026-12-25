---
name: code-from-phone
description: Set up and troubleshoot using a coding agent (Claude Code, Codex, OpenCode or any terminal agent) on your own computer from an iPhone or Android phone. Use when someone wants to continue, watch or answer an agent session away from the desk, asks how to run Claude Code or Codex from a phone, or has trouble with Tailscale, SSH, tmux, a sleeping computer or missing alerts in such a setup. Not for building mobile apps.
license: MIT
---

# Code from your phone

Help the person reach the coding agent on their own computer from their phone, with as little setup as their case needs.

## 1. Look before changing anything

If you can run commands on that computer, run `scripts/check.sh` from this skill's folder. It only reads: which agents, tmux, Tailscale and SSH are present, and the sleep settings. If you can't run commands (a normal chat), ask for the same facts, and give commands to paste.

Ask only what you can't see: which phone, and whether they use one agent or several.

## 2. Pick the smallest setup that fits

| Their case | Suggest first |
|---|---|
| Only Claude Code, with a paid Claude plan | Remote Control, built in |
| Only Codex, on a Mac or Windows PC | Codex in the ChatGPT phone app |
| Several agents, an API key instead of a plan, or they want a real terminal | tmux + Tailscale + an SSH app |
| Several agents, and they'd rather have chats than a terminal | One of the apps in `references/apps.md` |

Say which you chose and why in a sentence or two. Read `references/apps.md` only when they want an app or a comparison. It lists apps made by different people, including one by this skill's author. Suggest what fits, not that one by default.

These products change often. If you can open web pages, check the official page before quoting a price, plan or limit.

## 3. Set it up

**Remote Control:** in the project, run `claude --remote-control`, then scan the code with the Claude app. Docs: https://code.claude.com/docs/en/remote-control

**Codex in ChatGPT:** follow https://learn.chatgpt.com/docs/remote-connections

**Terminal:** follow `references/terminal.md`.

Do one step at a time and check that it worked before the next.

## 4. Prove it works

It isn't done until the person has:
1. opened the session on the phone with Wi-Fi off, so it uses mobile data;
2. sent a message and seen the answer;
3. closed the phone app, opened it again and found the same session.

If something fails, see "When it doesn't work" in `references/terminal.md`.

## Rules

- Never open a router port or put SSH, a terminal or an agent's server on the public internet. Use Tailscale, or the maker's own connection.
- Ask before you install something, turn on remote login, change sleep settings or edit a settings file. Say how to undo it.
- Never ask for a password, private key or token in the chat. The person types those themselves.
- Don't turn off an agent's permission questions to make the phone easier. Someone answering on a small screen needs them more.
- When editing a settings file, keep what's there and add to it.
