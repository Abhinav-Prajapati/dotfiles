#
# ███████╗███████╗██╗  ██╗
# ╚══███╔╝██╔════╝██║  ██║
#   ███╔╝ ███████╗███████║
#  ███╔╝  ╚════██║██╔══██║
# ███████╗███████║██║  ██║
# ╚══════╝╚══════╝╚═╝  ╚═╝
#

########################################################################################
###                              OH MY ZSH CONFIGURATION                             ###
########################################################################################

# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Set theme for Oh My Zsh (see suggestions below for a powerful alternative)
ZSH_THEME="robbyrussell"

# Load Oh My Zsh plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-fzf-history-search
)

# Source Oh My Zsh itself
source "$ZSH/oh-my-zsh.sh"


########################################################################################
###                           PATH & ENVIRONMENT VARIABLES                           ###
########################################################################################

# Set a capable terminal type
export TERM="xterm-256color"

# Bun installation
export BUN_INSTALL="$HOME/.bun"

# NVM (Node Version Manager) directory
export NVM_DIR="$HOME/.nvm"

# CUDA paths
export CUDA_HOME="/opt/cuda"

# Prepend custom paths. Zsh handles PATH uniqueness, so duplicates are okay.
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$CUDA_HOME/bin:$PATH"
export LD_LIBRARY_PATH="$CUDA_HOME/lib64:$LD_LIBRARY_PATH"


########################################################################################
###                                       ALIASES                                    ###
########################################################################################

# --- System & General ---
alias c='clear'
alias sourcezsh='source ~/.zshrc'
alias ls='eza --icons'
alias v='nvim'
alias y='yazi'

# --- Git ---
alias lg='lazygit'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias glog='git log --oneline --graph --decorate --all'
alias gch='git checkout'
alias gb='git branch'

# --- Docker ---
alias d='docker'
alias dc='docker compose'
alias dcd='docker compose down'
alias dcu='docker compose up -d'
alias ld='lazydocker'

# --- Tmux ---
alias t='tmux -u'
alias tsource='tmux source-file ~/.tmux.conf'


########################################################################################
###                         COMPLETIONS & UTILITY INITIALIZATION                     ###
########################################################################################

# --- NVM (Node Version Manager) ---
# This loads NVM and its bash completion
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# --- Bun Completions ---
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# --- Zoxide (Smart Directory Jumper) ---
# Replaces the 'cd' command with zoxide's smart jumper
eval "$(zoxide init zsh --cmd cd)"

########################################################################################
###                                TMUX AUTO-START LOGIC                               ###
########################################################################################

# ==> CONFIGURATION
# Set the desired auto-start behavior.
# "prompt": Use fzf to ask which session to attach to.
# "direct": Directly attach to the session defined in TMUX_DEFAULT_SESSION.
TMUX_AUTO_MODE="direct"

# The name of the session to attach to when TMUX_AUTO_MODE is "direct".
TMUX_DEFAULT_SESSION="titan"


# Auto-start tmux if not already inside a tmux or VS Code terminal session
if [[ -z "$TMUX" && "$TERM_PROGRAM" != "vscode" ]]; then
    # Function to create a session if it doesn't already exist
    _create_tmux_session() {
        local session=$1
        # Check if the session name is not empty before proceeding
        if [[ -n "$session" ]]; then
            if ! tmux has-session -t "$session" 2>/dev/null; then
                tmux new-session -d -s "$session"
            fi
        fi
    }

    # Ensure base sessions "work" and "titan" always exist
    _create_tmux_session "work"
    _create_tmux_session "titan"
    # Also ensure the default session exists, in case it's different
    _create_tmux_session "$TMUX_DEFAULT_SESSION"


    # Decide whether to prompt the user or attach directly
    if [[ "$TMUX_AUTO_MODE" == "direct" ]]; then
        # Direct mode: Attach to the default session
        tmux -u attach -t "$TMUX_DEFAULT_SESSION"
    else
        # Prompt mode: Use fzf to let the user pick a session
        CHOICE=$(tmux ls | awk -F: '{print $1}' | fzf --prompt="Attach to tmux session: ")

        # Attach if the user made a choice
        if [[ -n "$CHOICE" ]]; then
            tmux -u attach -t "$CHOICE"
        fi
    fi
fi

export PATH=/home/titan/.local/bin:/opt/cuda/bin:/home/titan/.bun/bin:/opt/cuda/bin:/home/titan/.bun/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:/var/lib/flatpak/exports/bin:/usr/lib/jvm/default/bin:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl:/var/lib/snapd/snap/bin
source /usr/share/nvm/init-nvm.sh
export UV_CACHE_DIR=/mnt/vault/cache/uv