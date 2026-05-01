### OH MY ZSH CONFIGURATION 

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-fzf-history-search
)
source "$ZSH/oh-my-zsh.sh"

### PATH & ENVIRONMENT VARIABLES

export TERM="xterm-256color"
export NVM_DIR="$HOME/.nvm"

### ALIASES

alias c='clear'
alias sourcezsh='source ~/.zshrc'
alias ls='eza --icons'
alias v='nvim'
alias y='yazi'


### COMPLETIONS & UTILITY INITIALIZATIO

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

eval "$(zoxide init zsh --cmd cd)"

### TMUX AUTO LOAD ON STARTUP
TMUX_AUTO_MODE="direct"
TMUX_DEFAULT_SESSION="titan"
if [[ -z "$TMUX" && "$TERM_PROGRAM" != "vscode" ]]; then
    _create_tmux_session() {
        local session=$1
        if [[ -n "$session" ]]; then
            if ! tmux has-session -t "$session" 2>/dev/null; then
                tmux new-session -d -s "$session"
            fi
        fi
    }

    _create_tmux_session "work"
    _create_tmux_session "titan"
    _create_tmux_session "$TMUX_DEFAULT_SESSION"

    if [[ "$TMUX_AUTO_MODE" == "direct" ]]; then
        tmux -u attach -t "$TMUX_DEFAULT_SESSION"
    else
        CHOICE=$(tmux ls | awk -F: '{print $1}' | fzf --prompt="Attach to tmux session: ")
        if [[ -n "$CHOICE" ]]; then
            tmux -u attach -t "$CHOICE"
        fi
    fi
fi
