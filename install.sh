#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# base packages
if command -v pacman >/dev/null; then
  sudo pacman -S --needed --noconfirm zsh eza bat ripgrep tmux fzf wl-clipboard git curl neovim alacritty ttf-meslo-nerd jq
elif command -v apt-get >/dev/null; then
  sudo apt-get update && sudo apt-get install -y zsh eza bat ripgrep tmux fzf xclip git curl jq
fi

# oh-my-zsh
[ -d "$HOME/.oh-my-zsh" ] || sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"
clone_if_missing() { [ -d "$2" ] || git clone --depth=1 "$1" "$2"; }

clone_if_missing https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
clone_if_missing https://github.com/zsh-users/zsh-history-substring-search "$ZSH_CUSTOM/plugins/zsh-history-substring-search"
clone_if_missing https://github.com/agkozak/zsh-z "$ZSH_CUSTOM/plugins/zsh-z"

# powerlevel10k (macOS gets it from brew, see .zshrc)
[ "$(uname)" = Darwin ] || clone_if_missing https://github.com/romkatv/powerlevel10k "$HOME/.local/share/powerlevel10k"

# tmux + tpm
clone_if_missing https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# symlinks
ln -sf "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
mkdir -p "$HOME/.config/tmux"
ln -sf "$DOTFILES/tmux/tmux.conf" "$HOME/.tmux.conf"
mkdir -p "$HOME/.config/nvim"
ln -sf "$DOTFILES"/nvim/* "$HOME/.config/nvim/" 2>/dev/null || true

# alacritty: macOS-only keys (Buttonless, blur) break the Linux config
mkdir -p "$HOME/.config/alacritty"
if [ "$(uname)" = Darwin ]; then A=alacritty.toml; else A=alacritty-linux.toml; fi
ln -sf "$DOTFILES/alacritty/$A" "$HOME/.config/alacritty/alacritty.toml"
[ -d "$HOME/.config/alacritty/themes" ] || ln -sfn "$DOTFILES/alacritty/themes" "$HOME/.config/alacritty/themes"

echo "done. run: chsh -s \$(which zsh); in tmux press prefix+I to install plugins"
