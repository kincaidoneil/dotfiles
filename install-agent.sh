#!/bin/bash
# Installs the global agent instructions on a remote agent machine, such as a Claude Code cloud
# environment. It is not the full install.sh. See README.md, "Agent GitHub identity".
#
#   curl -fsSL https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install-agent.sh | bash
#
# It leaves gh alone: cloud sessions act as the GitHub account connected to claude.ai.

set -euo pipefail

src=${DOTFILES_URL:-https://raw.githubusercontent.com/kincaidoneil/dotfiles/main}

mkdir -p "$HOME/.claude" "$HOME/.codex"
# Claude Code reads ~/.claude/CLAUDE.md and Codex reads ~/.codex/AGENTS.md as user instructions.
curl -fsSL "$src/AGENTS.md" -o "$HOME/.claude/CLAUDE.md"
cp "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md"
echo "install-agent: installed agent instructions in ~/.claude and ~/.codex"
