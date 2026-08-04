# dotfiles

bash + Homebrew (Linuxbrew) ベースの dotfiles。dev containers での利用を想定。

## 含まれるツール (Brewfile)

- gh (GitHub CLI)
- neovim
- starship
- mise
- git

## セットアップ

```bash
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
bash install.sh
```

- 既存の設定ファイルは `.bak` に退避されます(念のため)
- Homebrew のインストールを省略する場合: `SKIP_BREW=1 bash install.sh`
- 再実行しても安全(冪等)

## dev containers での利用

VS Code の settings.json に以下を設定すると、コンテナ作成時に自動適用されます。

```jsonc
{
  "dotfiles.repository": "<your-account>/dotfiles",
  "dotfiles.installCommand": "install.sh"
}
```

コンテナ起動を速くしたい場合は installCommand を `SKIP_BREW=1 bash install.sh` 相当のラッパーにするか、環境変数で制御してください。

## git のユーザー設定

user.name / user.email はリポジトリに含めず `~/.gitconfig.local` に書きます。

```bash
cat <<'EOF' > ~/.gitconfig.local
[user]
	name = Your Name
	email = you@example.com
EOF
```

## 構成

```
├── install.sh              # symlink 作成 + brew bundle
├── Brewfile
├── bash/                   # .bashrc / .bash_profile
├── git/                    # .gitconfig / .gitignore_global
└── config/
    ├── nvim/init.lua       # 最小構成(ここから育てる)
    ├── starship.toml
    └── mise/config.toml
```
