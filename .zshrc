# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Keep path entries unique (path is tied to PATH).
typeset -U path

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"
# ZSH_THEME="ys"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/docker
# https://github.com/docker/for-win/issues/8336#issuecomment-719477466
docker
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/gitignore
gitignore
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/vi-mode
vi-mode
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/fzf
# https://stackoverflow.com/questions/49207381/how-to-solve-ctrl-t-key-binding-issue-for-fzf
# Put after vi-mode to make it work.
fzf
# https://github.com/zsh-users/zsh-autosuggestions
zsh-autosuggestions
# https://github.com/zsh-users/zsh-syntax-highlighting
zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias lazyvim='NVIM_APPNAME="lazyvim" nvim'
alias nvchad='NVIM_APPNAME="nvchad" nvim'

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Prepend a directory to PATH if it exists and isn't already included.
path_prepend() {
  local dir=${1%/}
  [[ -d $dir ]] || return 0
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) path=("$dir" $path) ;;
  esac
}

# Homebrew
# Put this at top so that app installed by Homebrew can be found.
if [ -x /home/linuxbrew/.linuxbrew/bin/brew ] && [ -z "${HOMEBREW_PREFIX:-}" ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

path_prepend "$HOME/.local/bin"

# rustup
path_prepend "$HOME/.cargo/bin"

# pipx
if command -v register-python-argcomplete &> /dev/null; then
  eval "$(register-python-argcomplete pipx)"
fi

# Fast Node Manager
if command -v fnm &> /dev/null; then
  eval "$(fnm env --use-on-cd --shell zsh)"
  eval "$(fnm completions --shell zsh)"
fi

# Set EDITOR to nvim if exists otherwise vim.
if command -v nvim &> /dev/null; then
  export EDITOR=nvim
else
  export EDITOR=vim
fi

# Codeium: No heartbeat executed
export no_proxy=127.0.0.1

# MiMo Code
path_prepend "$HOME/.mimocode/bin"

# Replace man with batman.
if command -v batman &> /dev/null; then
  eval "$(batman --export-env)"
fi

# Set up fzf key bindings and fuzzy completion.
if command -v fzf &> /dev/null; then
  source <(fzf --zsh)
fi

# Flutter & Android SDK
path_prepend "$HOME/flutter/bin"
if [ -d "/mnt/c/Users/$USER/AppData/Local/Android/Sdk" ]; then
  export ANDROID_HOME="/mnt/c/Users/$USER/AppData/Local/Android/Sdk"
  export ANDROID_SDK_ROOT="$ANDROID_HOME"
  path_prepend "$ANDROID_HOME/platform-tools"
  path_prepend "$ANDROID_HOME/cmdline-tools/latest/bin"
  path_prepend "$ANDROID_HOME/emulator"
fi

# Added by codearts installer
path_prepend "$HOME/.codeartsdoer/installers"

# QODER_DISPATCHER_PATH v1
path_prepend "$HOME/.qoder/entry"
# END QODER_DISPATCHER_PATH v1

# Starship
# Avoid Executing command "/usr/bin/git" timed out.
# Ref: https://starship.rs/faq/#why-do-i-see-executing-command-timed-out-warnings
if command -v starship &> /dev/null; then
  export STARSHIP_LOG=error
  eval "$(starship init zsh)"
fi
