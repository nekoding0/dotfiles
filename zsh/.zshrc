
# ================================

# ⚡ ZSH ULTRA FAST CONFIG (CLEAN)

# ================================

# 🚀 Powerlevel10k Instant Prompt (WAJIB PALING ATAS)

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ================================

# 🧠 BASIC SETTINGS

# ================================

export PATH=$HOME/bin:/usr/local/bin:$PATH

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

setopt HIST_IGNORE_ALL_DUPS
setopt SHARE_HISTORY
setopt AUTO_CD

bindkey -e

# ================================

# ⚡ ZINIT INSTALL (AUTO)

# ================================

if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
mkdir -p "$HOME/.local/share/zinit"
git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"

# ================================

# 🔌 PLUGINS (MINIMAL & POWERFUL)

# ================================

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab
zinit light romkatv/powerlevel10k

# ================================

# ⚡ COMPLETION (SUPER FAST)

# ================================

autoload -Uz compinit
compinit -d ~/.cache/zcompdump

zstyle ':completion:*' menu no 
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=*'
zstyle ':completion:*' group-name ''
eval "$(dircolors -b)"
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ================================

# 🔥 FZF TAB (GAME CHANGER)

# ================================

zstyle ':fzf-tab:' switch-group ',' '.'
zstyle ':fzf-tab:' preview 'bat --color=always $realpath 2>/dev/null'
zstyle ':fzf-tab' fzf-command fzf 
zstyle ':fzf-tab' continuous-trigger '/'

# ================================

# ⚡ AUTOSUGGEST (NO DELAY)

# ================================

ZSH_AUTOSUGGEST_USE_ASYNC=1
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# ================================

# ⚡ KEYBINDING

# ================================

# bindkey '^I' menu-complete

# ================================

# 📦 FZF INTEGRATION

# ================================

[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ] && source /usr/share/doc/fzf/examples/completion.zsh

# FZF UI 
export FZF_DEFAULT_OPTS='--height 40% --reverse --border --inline-info'

# Preview File 
export FZF_CTRL_T_OPTS="--preview 'bat --color=always {}' --preview-window right:60%"
# Preview Folder 
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# ================================

# 🚀 ZOXIDE INIT

# ================================

eval "$(zoxide init zsh)"

# ================================

# 🚀 LAZY LOAD NVM (ANTI LEMOT)

# ================================

export NVM_DIR="$HOME/.nvm"

load_nvm() {
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
}

alias node='load_nvm && node'
alias npm='load_nvm && npm'
alias npx='load_nvm && npx'

# ================================

# 🎨 ALIASES MODERN CLI

# ================================

alias ls='eza --icons'
alias ll='eza -lah --icons'
alias tree='eza --tree --icons'
alias cat='bat'
alias cd='z'
alias g='git'
alias lg='lazygit'
alias top='btop'
alias zi='z -i'

# ================================

# 🎯 LOAD PROMPT

# ================================

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
