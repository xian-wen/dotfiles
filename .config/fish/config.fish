if status is-interactive
    # Commands to run in interactive sessions can go here
    # fish_config theme choose Dracula # colorscheme

    # Disable greeting message.
    set -g fish_greeting
    # Use vi-mode.
    set -g fish_key_bindings fish_vi_key_bindings
end

# Homebrew
# Put this at top so that app installed by Homebrew can be found.
if test -x /home/linuxbrew/.linuxbrew/bin/brew; and test -z "$HOMEBREW_PREFIX"
    /home/linuxbrew/.linuxbrew/bin/brew shellenv | source
end

fish_add_path -P $HOME/.local/bin

# rustup
fish_add_path -P $HOME/.cargo/bin

# pipx
if command -q register-python-argcomplete
    register-python-argcomplete --shell fish pipx | source
end

# Fast Node Manager
if command -q fnm
    fnm env --use-on-cd --shell fish | source
    fnm completions --shell fish | source
end

# Set EDITOR to nvim if exists otherwise vim.
if command -q nvim
    set -gx EDITOR nvim
else
    set -gx EDITOR vim
end

# Replace man with batman.
if command -q batman
    batman --export-env | source
end

# Set up fzf key bindings.
if command -q fzf
    fzf --fish | source
end

# Flutter & Android SDK
fish_add_path -P $HOME/flutter/bin
if test -d "/mnt/c/Users/$USER/AppData/Local/Android/Sdk"
    set -gx ANDROID_HOME "/mnt/c/Users/$USER/AppData/Local/Android/Sdk"
    set -gx ANDROID_SDK_ROOT $ANDROID_HOME
    fish_add_path -P $ANDROID_HOME/platform-tools
    fish_add_path -P $ANDROID_HOME/cmdline-tools/latest/bin
    fish_add_path -P $ANDROID_HOME/emulator
end

# Codeium: No heartbeat executed
set -gx no_proxy 127.0.0.1

# MiMo Code
fish_add_path -P $HOME/.mimocode/bin

# Added by codearts installer
fish_add_path -P $HOME/.codeartsdoer/installers

# QODER_DISPATCHER_PATH v1
fish_add_path -P $HOME/.qoder/entry
# END QODER_DISPATCHER_PATH v1

# Starship
# Avoid Executing command "/usr/bin/git" timed out.
# Ref: https://starship.rs/faq/#why-do-i-see-executing-command-timed-out-warnings
if command -q starship
    set -gx STARSHIP_LOG error
    starship init fish | source
end
