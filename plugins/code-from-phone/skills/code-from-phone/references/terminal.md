# tmux + Tailscale + an SSH app

Free pieces, and it works with any agent that runs in a terminal. The computer can be a Mac or Linux. On Windows, do the computer's part inside WSL.

## Set up

1. **Tailscale** on the phone and the computer, signed in with the same account: https://tailscale.com/download. Find the computer's address with `tailscale ip -4`. It starts with 100.
2. **Let the computer accept SSH.** Mac: System Settings → General → Sharing → Remote Login, and allow only the person's own user. Ubuntu or Debian: `sudo apt install openssh-server`. Prefer a key to a password.
3. **tmux:** `brew install tmux` or `sudo apt install tmux`. In the project's folder, on the computer: `tmux new -A -s agent`, then start the agent in it. The same command joins it again later.
4. **Scrolling by touch:** add `set -g mouse on` to `~/.tmux.conf`, then `tmux source-file ~/.tmux.conf`.
5. **On the phone:** any SSH app. Host: the 100 address. User: the person's user name on the computer. Then run `tmux new -A -s agent`.
6. **Stay awake.** A Mac on its charger: `caffeinate -s` holds off sleep while it runs. A laptop still sleeps with the lid closed. Linux: check the desktop's power settings.
7. **Alerts (optional).** Claude Code can run a command from a `Notification` hook in `~/.claude/settings.json`: https://code.claude.com/docs/en/hooks. A service such as https://ntfy.sh turns that into a phone notification. On its public server, anyone who knows the topic's name can read it, so use a long random name and keep project details out of the text.

To leave without stopping the agent: close the app, or press Ctrl+B then D.

## When it doesn't work

| What they see | Likely cause | Try |
|---|---|---|
| Connection times out | Tailscale is off on one side, or the computer sleeps | Open Tailscale on both. Wake the computer |
| Works on Wi-Fi only | They used the home address (192.168… or 10…) | Use the 100 address |
| Connection refused | SSH isn't on | Step 2 |
| `tmux: command not found` on a Mac | SSH doesn't know Homebrew's folder | `/opt/homebrew/bin/tmux`, or `/usr/local/bin/tmux` on Intel |
| Claude Code asks to log in again | On a Mac the login is in the Keychain, which can be locked over SSH | Start the tmux session on the Mac itself, then join it from the phone |
| The screen has a strange size | tmux is fitting another screen | `tmux attach -d -t agent` disconnects the others |
| A new line sends the message | The phone keyboard's return key | Ctrl+J in Claude Code |
| The session is gone | The computer restarted | Start it again. Claude Code: `claude --continue` |
