# Dotfiles

Personal setup for macOS and Linux (Arch/Omarchy).

## Contents

- `zsh/` — `.zshrc`, `.p10k.zsh` (oh-my-zsh + powerlevel10k). macOS-only lines sit in one `# --- macOS only ---` block
- `alacritty/` — terminal config: `alacritty.toml` (macOS), `alacritty-linux.toml` (Linux)
- `nvim/` — Neovim config, based on [NvChad](https://github.com/NvChad/NvChad) (starter template)
- `tmux/` — tmux config
- `macos/` — macOS only:
  - `aerospace/` — [AeroSpace](https://github.com/nikitabobko/AeroSpace) tiling window manager config
  - `sketchybar/` — [sketchybar](https://github.com/FelixKratz/SketchyBar) status bar config, based on [TheGoldenPatrik1/sketchybar-config](https://github.com/TheGoldenPatrik1/sketchybar-config), adapted to talk to AeroSpace instead of yabai (workspace switching, active-workspace highlight, per-workspace app icons)

## Install

```bash
./install.sh
```

Installs packages (pacman or apt), oh-my-zsh + zsh plugins + tpm (+ powerlevel10k on Linux), then symlinks `zsh/.zshrc`, `zsh/.p10k.zsh`, `tmux/tmux.conf`, alacritty config and `nvim/` into `$HOME`.

macOS: AeroSpace and sketchybar aren't auto-symlinked — copy/symlink `macos/aerospace/` to `~/.config/aerospace` and `macos/sketchybar/` to `~/.config/sketchybar` manually.
