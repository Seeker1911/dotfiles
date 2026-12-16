# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"
# ZSH_THEME="fino-time"
ZSH_THEME="mp"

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
# zstyle ':omz:update' mode auto      # update automatically without asking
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
# plugins=(git aws alias-finder 1password brew docker dotenv macos man mosh node pyenv python tailscale fzf gh gitignore keychain npm nvm pip per-directory-history ssh stripe vi-mode vim-interaction yarn web-search)
plugins=(git aws alias-finder aliases 1password brew docker mosh node pyenv tailscale gh gitignore npm nvm pip ssh vi-mode yarn web-search)

zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' cheaper yes

source $ZSH/oh-my-zsh.sh
unsetopt hist_ignore_space

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias vim=nvim
alias weather='curl wttr.in/nashville'
alias weathr='weathr --imperial --auto-location'
alias cleangit='git branch | grep -vE "(^\*|master|develop|main)" | xargs git branch -d'
alias peek="AWS_PROFILE=peek-dev npx @peek-tech/peek-cli"
alias peek-env="npx @peek-tech/peek-cli get-env --prefix /apps/consumer/backend/"
alias peek-sso="aws sso login --sso-session peek"
alias posting-dev='posting --collection ~/posting/discovery-backend/collection --env ~/posting/discovery-backend/posting.env'
alias posting-prod='posting --collection ~/posting/discovery-backend/collection --env ~/posting/discovery-backend/posting.env --env ~/posting/discovery-backend/prod.env'
alias posting-notifications='posting --collection ~/posting/notifications/collection --env ~/posting/notifications/posting.env'
alias blacklight='open "$(ssh cyberdeck blacklight-url | tail -1)"'
alias vkeys="$HOME/dotfiles/bin/vorssaint-shortcuts.py"

export XDG_CONFIG_HOME="$HOME/.config"
export EDITOR='nvim'
export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git/*" --glob "!dist/*" --glob "!node_modules/*"'
export FZF_DEFAULT_OPTS='--height 80% --border'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
_fzf_compgen_path() { fd --hidden --follow --exclude .git . "$1" }
_fzf_compgen_dir()  { fd --type d --hidden --follow --exclude .git . "$1" }
export PYENV_VIRTUALENV_VERBOSE_ACTIVATE=true
export NVM_DIR="$HOME/.nvm"

export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$HOME/.cargo/bin:$PATH

if command -v direnv >/dev/null; then
	eval "$(direnv hook zsh)"
fi

eval "$(fzf --zsh)"

[ -f ~/.secrets.sh ] && source ~/.secrets.sh

_dedoc_pick() {
    local docset="$1"; shift
    local query="$*"
    local pick
    pick=$(dedoc search "$docset" "$query" --porcelain \
      | fzf --height=40% --reverse \
             --preview "dedoc open $docset {} 2>/dev/null | head -60" \
             --preview-window=right:60%:wrap)
    [[ -n "$pick" ]] && dedoc open "$docset" "$pick" | less -R
  }
  omzp() { ls $ZSH/plugins | fzf --preview "glow -s dark $ZSH/plugins/{}/README.md" --preview-window=right:70% }
  js() { _dedoc_pick javascript "$@" }
  ts() { _dedoc_pick typescript "$@" }
