# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git)
source $ZSH/oh-my-zsh.sh

# Aliases
alias vim='nvim'
alias ls='eza --icons --group-directories-first'
alias code='"/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"'

# PATH
export PATH="$HOME/.opencode/bin:$PATH:$HOME/.local/bin"

# Mamba
export MAMBA_EXE='/Users/andrewluo/miniforge3/bin/mamba'
export MAMBA_ROOT_PREFIX='/Users/andrewluo/miniforge3'
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2>/dev/null)"
if [ $? -eq 0 ]; then
  eval "$__mamba_setup"
else
  alias mamba="$MAMBA_EXE"
fi
unset __mamba_setup

# Prompt
eval "$(starship init zsh)"
source "$ZSH/custom/plugins/zshrinkwrap/zshrinkwrap.plugin.zsh"
