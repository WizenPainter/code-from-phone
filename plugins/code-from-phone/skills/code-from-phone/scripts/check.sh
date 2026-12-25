#!/bin/sh
# Reads what's on this computer. Changes nothing and sends nothing.
PATH="$PATH:/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:/Applications/Tailscale.app/Contents/MacOS"
has() { command -v "$1" >/dev/null 2>&1; }
os=$(uname -s)
echo "computer: $os $(uname -m)"
for a in claude codex opencode; do
  if has "$a"; then echo "agent $a: installed"; else echo "agent $a: not found"; fi
done
if has tmux; then
  echo "tmux: $(tmux -V 2>/dev/null), $(tmux ls 2>/dev/null | wc -l | tr -d ' ') sessions"
else echo "tmux: not found"; fi
ts=""
for t in tailscale Tailscale; do has "$t" && { ts=$t; break; }; done
if [ -z "$ts" ]; then echo "tailscale: not found"
elif "$ts" status >/dev/null 2>&1; then echo "tailscale: connected"
else echo "tailscale: installed, not connected"; fi
if has nc; then
  if nc -z -w 2 127.0.0.1 22 >/dev/null 2>&1; then echo "ssh: accepting connections"; else echo "ssh: off, or not on port 22"; fi
else echo "ssh: can't tell (nc is missing)"; fi
if [ "$os" = Darwin ]; then
  s=$(pmset -g 2>/dev/null | awk '$1=="sleep"{print $2}')
  if [ "$s" = 0 ]; then echo "sleep: never, with the current power source"; else echo "sleep: after ${s:-?} minutes idle, with the current power source"; fi
fi
[ -n "$SSH_CONNECTION" ] && echo "note: you're already connected over SSH"
exit 0
