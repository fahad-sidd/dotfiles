# ~/.aliases.zsh — every alias lives here; ~/.zshrc defines none.

# ---------- Navigation ----------
alias ..='cd ../'                     # up 1 level
alias cd..='cd ../'                   # for fast typers
alias .2='cd ../../'                  # up 2 levels
alias .3='cd ../../../'               # up 3 levels
alias .4='cd ../../../../'            # up 4 levels
alias .5='cd ../../../../../'         # up 5 levels
alias .6='cd ../../../../../../'      # up 6 levels
alias -- -='cd -'                     # back to previous directory

# ---------- Listing (colors come from CLICOLOR=1 in .zshrc) ----------
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'
alias lsl='ls -l'
alias lsa='ls -a'

# ---------- Search & history ----------
alias grep='grep --color=auto --exclude-dir={.git,.svn,.hg,.idea}'
alias egrep='grep -E --color=auto --exclude-dir={.git,.svn,.hg,.idea}'
alias fgrep='grep -F --color=auto --exclude-dir={.git,.svn,.hg,.idea}'
alias history='fc -l 1'               # full history, not just the last 16

# ---------- General ----------
alias c='clear'
alias vim='nvim'
command -v bat >/dev/null && alias cat='bat'

# ---------- System ----------
alias shutdown='sudo shutdown -h now'
alias halt='sudo halt'
alias reboot='sudo reboot'

# ---------- Git ----------
alias guc='git reset --soft HEAD~1'   # undo last commit, keep changes staged

# ---------- Neovim ----------
alias viminit='nvim ~/.config/nvim/init.vim'

# ---------- Tmux ----------
alias tls='tmux ls'
alias ta='tmux attach'
alias tat='tmux attach -t'

# ---------- Dotfiles (bare repo) ----------
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
