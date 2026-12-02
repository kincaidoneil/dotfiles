# Kincaid's Dotfiles

### Install (macOS, Linux)

```bash
curl -s https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install.sh | bash -s
```

- Installs Homebrew (if not present)
- Installs development tools and runtimes
- Symlinks dotfiles (`.zshrc`, `.gitconfig`)
- Configures Zsh with plugins
- Sets up Claude Code and agent skills

Skills come from two places. `skills-lock.json` pins the ones the [skills CLI](https://skills.sh) installs, and `skills/` holds the ones we maintain by hand. The install script links both into `~/.claude/skills` and `~/.agents/skills`, so Claude Code and Codex see the same set.

### Agent GitHub identity

Agents comment, review, and open PRs as the `kincaidoneil-agent` GitHub App. `agent-bin/gh` wraps `gh` and uses an App token when `AGENT_GITHUB_APP_ID` and `AGENT_GITHUB_APP_KEY` are set. `claude-settings.json` sets them for Claude Code only.

#### Configure new Mac

Running `install.sh` copies the App key from 1Password into the Keychain. If 1Password wasn't set up yet, run `agent-github-key-install` later.

#### Configure Claude Code cloud environments

1. Add to setup script: `curl -fsSL https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install-agent.sh | bash`
1. Set environment variables:
    - `AGENT_GITHUB_APP_ID=5911907`
    - `AGENT_GITHUB_APP_KEY` from `security find-generic-password -s agent-github-app-key -w | pbcopy`.

#### Rotating the key

Generate a new one in the App's settings, replace it in 1Password, run `agent-github-key-install` on each machine, update each cloud environment, then delete the old key.

### Keys and signing

Use 1Password to [manage SSH keys](https://developer.1password.com/docs/ssh/) and configure [SSH commit signing](https://developer.1password.com/docs/ssh/git-commit-signing).
