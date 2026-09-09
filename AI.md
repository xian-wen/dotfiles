# AI Agent CLIs

## Copilot CLI

### Install

[Install Copilot CLI](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli#installing-with-homebrew-macos-and-linux).

```bash
brew install copilot-cli
```

Or [install with curl](https://github.com/features/copilot/cli).

```bash
curl -fsSL https://gh.io/copilot-install | bash
```

### Authenticate

If having [GitHub CLI](#github-cli) installed and authenticated, pass; otherwise [run](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/authenticate-copilot-cli#authenticate-with-copilot-login)

```bash
copilot login
```

### Upgrade

Upgrade Copilot CLI.

```bash
brew upgrade copilot-cli
```

### Uninstall

Uninstall Copilot CLI.

```bash
brew uninstall copilot-cli
```

## Claude Code

### Install

[Install Claude Code](https://code.claude.com/docs/en/overview#homebrew).

```bash
brew install --cask claude-code
```

Or [install with curl](https://code.claude.com/docs/en/overview#native-install-recommended).

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Create a symbolic link to update configuration.

```bash
ln -sf /home/xianwen/.dotfiles/.claude/settings.json ~/.claude/
```

[Replace the API key](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration#step-2-connect-claude-to-openrouter) with your own key.

### Authenticate

[Log in](https://code.claude.com/docs/en/quickstart#step-2-log-in-to-your-account).

```bash
/login
```

### Upgrade

Upgrade Claude Code.

```bash
brew upgrade claude-code
```

### Uninstall

Uninstall Claude Code.

```bash
brew uninstall claude-code
```

## Crush

### Install

[Install Crush](https://charmbracelet-crush.mintlify.app/installation#package-managers).

```bash
brew install charmbracelet/tap/crush
```

### Upgrade

Upgrade Crush.

```bash
brew upgrade charmbracelet/tap/crush
```

### Uninstall

Uninstall Crush.

```bash
brew uninstall charmbracelet/tap/crush
```

## OpenCode

### Install

[Install OpenCode](https://opencode.ai/).

```bash
brew install anomalyco/tap/opencode
```

Or [install with curl](https://opencode.ai/).

```bash
curl -fsSL https://opencode.ai/install | bash
```

### Upgrade

Upgrade OpenCode.

```bash
brew upgrade anomalyco/tap/opencode
```

If installed with curl, run

```bash
opencode upgrade
```

### Uninstall

Uninstall OpenCode.

```bash
brew uninstall anomalyco/tap/opencode
```

If installed with curl, run

```bash
opencode uninstall
```

## MiMo Code

### Install

[Install MiMo Code](https://mimo.xiaomi.com/mimocode/install).

```bash
curl -fsSL https://mimo.xiaomi.com/install | bash -s -- --no-modify-path
```

Create a symbolic link to add MiMo Code to PATH.

```bash
ln -sf /home/xianwen/.dotfiles/.bashrc ~/
ln -sf /home/xianwen/.dotfiles/.config/fish/ ~/.config/
ln -sf /home/xianwen/.dotfiles/.zshrc ~/
```

### Upgrade

Upgrade MiMo Code.

```bash
mimo upgrade
```

### Uninstall

Uninstall MiMo Code.

```bash
mimo uninstall
```

## AtomCode

### Install

[Install AtomCode](https://atomcode.atomgit.com/docs/en/getting-started.html).

```bash
brew install --cask atomcode
```

Or [install with curl](https://atomcode.atomgit.com/docs/en/getting-started.html).

```bash
curl -fsSL https://raw.atomgit.com/atomgit_atomcode/atomcode/raw/main/scripts/install.sh | sh
```

### Upgrade

Upgrade AtomCode.

```bash
brew upgrade --cask atomcode
```

If installed with curl, run

```bash
atomcode upgrade
```

### Uninstall

Uninstall AtomCode.

```bash
brew uninstall --cask atomcode
```

If installed with curl, [run](https://atomcode.atomgit.com/docs/en/getting-started.html).

```bash
atomcode uninstall
```

## Cline

### Install

[Install Cline](https://cline.bot/cli).

```bash
npm install -g cline
```

### Upgrade

Upgrade Cline.

```bash
npm update -g cline
```

### Uninstall

Uninstall Cline.

```bash
npm uninstall -g cline
```

## Freebuff

### Install

[Install Freebuff](https://freebuff.com/cli).

```bash
npm install -g freebuff
```

### Upgrade

Upgrade Freebuff.

```bash
npm update -g freebuff
```

### Uninstall

Uninstall Freebuff.

```bash
npm uninstall -g freebuff
```
