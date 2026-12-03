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

Agents comment, review, push, and open PRs as the `kincaidoneil-agent` GitHub account. Locally, `claude-settings.json` sets `GH_CONFIG_DIR` to `~/.config/gh-agent`, which `install.sh` writes: a gh config folder where the agent account is active, reusing the logins in the keyring. It also sets git's author and committer to the agent account and turns off commit signing, since the signing key is mine. My own shells keep using `~/.config/gh` and my git identity. In Claude Code cloud sessions, the GitHub account connected to claude.ai is `kincaidoneil-agent`.

Invite `kincaidoneil-agent` as a collaborator on each repo agents work on.

#### Configure new Mac

Log in to `gh` as both accounts, and end with yourself active:

```bash
gh auth login  # as kincaidoneil-agent, from a browser signed in to it
gh auth switch --user kincaidoneil
```

#### Configure Claude Code cloud environments

Add to the setup script: `curl -fsSL https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install-agent.sh | bash`. It installs the agent instructions.

### Keys and signing

Use 1Password to [manage SSH keys](https://developer.1password.com/docs/ssh/) and configure [SSH commit signing](https://developer.1password.com/docs/ssh/git-commit-signing).
