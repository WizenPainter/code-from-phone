# See what's on the computer

These commands only read. None of them changes a setting, saves a file or sends anything. Run the ones you need, and skip any the computer doesn't have.

| To learn | Command | Reading the answer |
|---|---|---|
| Mac or Linux | `uname -sm` | `Darwin` is a Mac |
| Which agents | `command -v claude codex opencode` | A path for each one that's installed |
| tmux and its sessions | `tmux -V` then `tmux ls` | "no server running" means no sessions yet |
| Tailscale | `tailscale status` | A list of devices means it's connected |
| Whether SSH answers | `ssh-keyscan -T 2 127.0.0.1` | Lines with keys mean it's on. Nothing means it's off, or on another port |
| When a Mac sleeps | `pmset -g` | The `sleep` line: minutes idle, 0 is never. It's for the current power source |

Not found? Before saying something is missing, look in `/opt/homebrew/bin`, `/usr/local/bin` and `~/.local/bin`. On a Mac, Tailscale's command can be inside the app: `/Applications/Tailscale.app/Contents/MacOS/Tailscale status`.
