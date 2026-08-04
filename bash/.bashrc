# ~/.bashrc

# 非対話シェルでは何もしない
case $- in
    *i*) ;;
      *) return;;
esac

# Homebrew (Linux / macOS)
if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
elif [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export EDITOR=nvim
export VISUAL=nvim

# history
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth
shopt -s histappend
shopt -s checkwinsize

# alias
alias ll='ls -alF'
alias la='ls -A'
alias vi='nvim'
alias vim='nvim'
alias g='git'
alias d='docker'
alias dc='docker compose'

# mise
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate bash)"
fi

# starship
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
fi

# gh 補完
if command -v gh >/dev/null 2>&1; then
  eval "$(gh completion -s bash)"
fi

# ローカル固有の設定
[ -f "$HOME/.bashrc.local" ] && . "$HOME/.bashrc.local"
