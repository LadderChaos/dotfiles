#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "Installing dotfiles from $DOTFILES"
echo ""

# Shell
echo "Linking shell configs..."
ln -sf "$DOTFILES/shell/starship.toml" "$HOME/.config/starship.toml"
mkdir -p "$HOME/.config/bat"
ln -sf "$DOTFILES/shell/bat.conf" "$HOME/.config/bat/config"
echo "  starship.toml -> ~/.config/starship.toml"
echo "  bat.conf -> ~/.config/bat/config"
echo ""

# Ghostty
echo "Linking Ghostty config..."
mkdir -p "$HOME/.config/ghostty"
ln -sf "$DOTFILES/ghostty/config" "$HOME/.config/ghostty/config"
echo "  config -> ~/.config/ghostty/config"
echo ""

# VS Code theme
echo "Installing Claude Dark VS Code theme..."
if command -v code &> /dev/null; then
  code --install-extension "$DOTFILES/vscode/claude-dark-theme/" 2>/dev/null || {
    echo "  Tip: package the theme first with 'cd vscode/claude-dark-theme && npx @vscode/vsce package'"
  }
else
  echo "  VS Code CLI not found, skipping theme install"
fi
echo ""

echo "Done!"
echo ""
echo "Notes:"
echo "  - zshrc is NOT auto-linked (too personal). Copy what you need from shell/zshrc"
echo "  - VS Code settings.json is NOT auto-linked. Copy from vscode/settings.json"
echo "  - Install fonts: brew install --cask font-jetbrains-mono font-inter"
echo "  - Install shell tools: brew install starship fzf eza bat zsh-autosuggestions zsh-syntax-highlighting"
