# ~/.zshrc  (no oh-my-zsh)

# ---------- PATH ----------
typeset -U path PATH fpath      # drop duplicate entries automatically
export GOPATH="$HOME/go"

path=(
  $HOME/.local/bin
  $GOPATH/bin
  $HOME/bin
  /usr/local/bin
  $path
  /usr/local/mysql/bin
)
export PATH

# ---------- Environment ----------
export EDITOR=nvim
export VISUAL=nvim
export CLICOLOR=1               # colored ls on macOS (replaces alias ls='ls -G')

# ---------- History (same file oh-my-zsh used, so nothing is lost) ----------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history         # save timestamps
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_ignore_space        # commands starting with a space aren't saved
setopt hist_verify              # !! expands for editing instead of running
setopt share_history            # share history across open tabs

# ---------- Shell behavior ----------
setopt auto_cd                  # type a folder name to cd into it
setopt auto_pushd pushd_ignore_dups pushdminus
setopt interactive_comments

# ---------- Completion ----------
fpath=(${HOMEBREW_PREFIX:-/usr/local}/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                                   # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'  # case-insensitive, partial
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# ---------- Key bindings ----------
bindkey -e                                                   # emacs-style (Ctrl-A, Ctrl-E, etc.)
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search                   # Up: history matching what you've typed
bindkey '^[[B' down-line-or-beginning-search                 # Down
bindkey '^[[3~' delete-char                                  # Fn-Delete

# ---------- Colored man pages (replaces colored-man-pages plugin) ----------
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;31m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;33m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;32m'
export LESS_TERMCAP_ue=$'\e[0m'
export GROFF_NO_SGR=1

# ---------- Personal files (only if present) ----------
# All aliases live in ~/.aliases.zsh; none are defined in this file.
[[ -r ~/.aliases.zsh ]]                  && source ~/.aliases.zsh
[[ -r ~/.not-public.zsh ]]               && source ~/.not-public.zsh
[[ -r ~/.iterm2_shell_integration.zsh ]] && source ~/.iterm2_shell_integration.zsh

# ---------- fzf (installed via git clone to ~/.fzf) ----------
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh

# ---------- Homebrew command-not-found ----------
HB_CNF_HANDLER="${HOMEBREW_REPOSITORY:-/usr/local/Homebrew}/Library/Homebrew/command-not-found/handler.sh"
[[ -f $HB_CNF_HANDLER ]] && source "$HB_CNF_HANDLER"

# ---------- Prompt ----------
eval "$(starship init zsh)"

# ---------- Must stay last ----------
ZSH_HL="${HOMEBREW_PREFIX:-/usr/local}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -r $ZSH_HL ]] && source "$ZSH_HL"
