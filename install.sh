#!/usr/bin/env bash
# dotfiles セットアップ: symlink 作成 + Homebrew でツール導入
# 使い方: bash install.sh        (SKIP_BREW=1 で brew を省略)
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info() { printf '\033[1;34m[dotfiles]\033[0m %s\n' "$*"; }

# --- symlink 作成(既存ファイルは .bak に退避) ---
link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "${dest}.bak"
    info "既存の $dest を ${dest}.bak に退避"
  fi
  ln -snf "$src" "$dest"
  info "link: $dest -> $src"
}

link "$DOTFILES_DIR/bash/.bashrc"          "$HOME/.bashrc"
link "$DOTFILES_DIR/bash/.bash_profile"    "$HOME/.bash_profile"
link "$DOTFILES_DIR/git/.gitconfig"        "$HOME/.gitconfig"
link "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
link "$DOTFILES_DIR/config/nvim"           "$HOME/.config/nvim"
link "$DOTFILES_DIR/config/starship.toml"  "$HOME/.config/starship.toml"
link "$DOTFILES_DIR/config/mise"           "$HOME/.config/mise"

# --- Homebrew ---
if [ "${SKIP_BREW:-0}" = "1" ]; then
  info "SKIP_BREW=1 のため Homebrew の処理をスキップ"
  exit 0
fi

if ! command -v brew >/dev/null 2>&1; then
  if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  elif [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    info "Homebrew をインストールします"
    NONINTERACTIVE=1 /bin/bash -c \
      "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
      eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
    elif [ -x /opt/homebrew/bin/brew ]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
  fi
fi

info "brew bundle を実行"
brew bundle --file "$DOTFILES_DIR/Brewfile"

info "Done. 新しいシェルを開くか 'exec bash -l' で反映してください"
