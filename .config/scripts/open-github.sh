#!/bin/sh
set -eu
# Accept the pane directory, with a fallback for the older tmux binding.
pane_dir=${1:-$(tmux display-message -p '#{pane_current_path}')}
cd -- "$pane_dir"
# Open the repo's pull requests page.
exec open "$(gh repo view --json url -q .url)/pulls"
