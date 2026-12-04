# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname $ZINIT_HOME)"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Add in Powerlevel10k
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Load completions
autoload -U compinit && compinit

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Ctrl+C: Fuzzy-find file or directory, preview with bat or tree
function fzf_cd_with_preview() {
  local target
  target=$(find . -type f -o -type d 2>/dev/null | fzf --preview '
    if [ -d {} ]; then
      tree -C -L 2 {}
    else
      bat --style=numbers --color=always {} || cat {}
    fi' --height=40% --layout=reverse --border) || return

  if [[ -d "$target" ]]; then
    cd "$target"
  else
    echo "$target"
  fi
}

# Bind Ctrl+C to this function
bindkey -s '^D' 'fzf_cd_with_preview\n'

# Keybindings
bindkey '^a' autosuggest-accept
bindkey '^h' history-search-backward
bindkey '^l' history-search-forward

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

# Show tree preview for 'cd' using fzf-tab
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'tree -C -L 2 $realpath'

# Aliases
alias ls='ls --color'
alias ll='ls --color -lah'

# Appending Node 22 to PATH
export PATH="/opt/homebrew/opt/node@22/bin:$PATH"
export PYENV_ROOT="$HOME/.pyenv"
export SSH_AUTH_SOCK="/Users/fabian/.bitwarden-ssh-agent.sock"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Disabling swap files for sops
export SOPS_EDITOR="vim -n -i NONE"

# Disabling claude code copy on mouse highlight
export CLAUDE_CODE_DISABLE_MOUSE=1
