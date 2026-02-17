#!/usr/bin/env bash
set -e

echo "📦 Creating folders..."
mkdir -p packages dconf dotfiles vscode fonts

echo "📦 Saving packages..."
dpkg --get-selections > packages/apt.txt
flatpak list --app --columns=application > packages/flatpak.txt

echo "🧠 Saving Cinnamon settings..."
dconf dump / > dconf/cinnamon.ini

echo "💻 Saving shell configs..."
cp ~/.bashrc ~/.profile ~/.bash_aliases dotfiles/ 2>/dev/null || true
cp ~/.zshrc dotfiles/ 2>/dev/null || true
cp ~/.gitconfig dotfiles/ 2>/dev/null || true

echo "🐚 Saving Oh My Zsh..."
cp -r ~/.oh-my-zsh dotfiles/ 2>/dev/null || true

echo "🧩 Saving VS Code..."
cp ~/.config/Code/User/settings.json vscode/ 2>/dev/null || true
code --list-extensions > vscode/extensions.txt

echo "🔤 Saving fonts..."
cp -r ~/.local/share/fonts/* fonts/ 2>/dev/null || true

echo "✅ BACKUP COMPLETE"
