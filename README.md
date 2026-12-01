## Kincaid's Dotfiles

#### Install (macOS, Linux)

```bash
curl -s https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install.sh | bash -s
```

- Installs Homebrew (if not present)
- Installs development tools and runtimes
- Symlinks dotfiles (`.zshrc`, `.gitconfig`)
- Configures Zsh with plugins
- Sets up Claude Code and agent skills

Skills come from two places. `skills-lock.json` pins the ones the [skills CLI](https://skills.sh) installs, and `skills/` holds the ones we maintain by hand. The install script links both into `~/.claude/skills` and `~/.agents/skills`, so Claude Code and Codex see the same set.

#### Setup on a fresh Linux box

Before running the install script, run this as root to create a new sudo account:

```bash
curl -s https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/add-user.sh | bash -s
```

#### Agent GitHub identity

Agents comment, review, and open PRs as the `kincaidoneil-agent` GitHub App, not as me. `agent-bin/gh` wraps `gh` and uses an App token when `AGENT_GITHUB_APP_ID` and `AGENT_GITHUB_APP_KEY` are set. `claude-settings.json` sets them for Claude Code only.

- **New Mac:** `install.sh` copies the App key from 1Password into the Keychain. If 1Password wasn't set up yet, run `agent-github-key-install` later.
- **Claude Code cloud environment** (in each environment's settings):
  - Setup script: `curl -fsSL https://raw.githubusercontent.com/kincaidoneil/dotfiles/main/install-agent.sh | bash`
  - Environment variables: `AGENT_GITHUB_APP_ID=5911907`, and `AGENT_GITHUB_APP_KEY` from `security find-generic-password -s agent-github-app-key -w | pbcopy`.
- **Replacing the key:** generate a new one in the App's settings, replace it in 1Password, run `agent-github-key-install` on each Mac, update each cloud environment, then delete the old key.

#### Keys and signing

Use 1Password to [manage SSH keys](https://developer.1password.com/docs/ssh/) and configure [SSH commit signing](https://developer.1password.com/docs/ssh/git-commit-signing).

<details>
<summary>Legacy GPG/SSH setup</summary>

#### Configure GPG Commit Signing

Import GPG secret key:

```bash
gpg --import [PATH]
```

If the key is expired, extend it:

```bash
gpg --edit-key [KEY_ID]
> key 1 # Select subkey, too!
> expire # Follow prompts to extend expiration
> save
```

You'll need to use an [older revision](https://github.com/kincaidoneil/dotfiles/blob/315dbe3b078480ced80b398e016c152980369c18/.gitconfig-darwin) of `.gitconfig-[PLATFORM]` and manually install GPG tools (`brew install gpg2 pinentry-mac`).

#### Generate New SSH Key

```bash
ssh-keygen -o -a 100 -t ed25519 -f ~/.ssh/id_ed25519
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

#### Add SSH Pubkey to Remote Server

Add `~/.ssh/id_ed25519.pub` contents to `~/.ssh/authorized_keys` on the remote server. See [this guide](https://cryptsus.com/blog/how-to-secure-your-ssh-server-with-public-key-elliptic-curve-ed25519-crypto.html) for more details.

#### Add SSH Config

Simplify SSH connections by adding entries to `~/.ssh/config`:

```
Host <NAME>
  HostName <IP_ADDRESS>
  ForwardAgent yes
  UseKeychain yes
```

</details>
