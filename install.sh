#!/usr/bin/env bash
set -e

echo "🔑 Sudo required"
sudo -v

echo "📦 Base system update"
sudo apt update

echo "📦 Installing essentials"
sudo apt install -y \
  git curl wget zsh flatpak \
  fonts-firacode unzip dconf-cli

# ---------- PACKAGES ----------
echo "📦 Restoring APT packages"
sudo dpkg --set-selections < packages/apt.txt
sudo apt-get dselect-upgrade -y

echo "📦 Restoring Flatpak apps"
xargs -a packages/flatpak.txt flatpak install -y

# ---------- ZSH + OH MY ZSH ----------
echo "🐚 Setting up Zsh"
chsh -s $(which zsh)

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  cp -r dotfiles/.oh-my-zsh ~/
fi

# ---------- DOTFILES ----------
echo "💻 Restoring dotfiles"
cp dotfiles/.bashrc ~/
cp dotfiles/.bash_aliases ~/
cp dotfiles/.profile ~/
cp dotfiles/.zshrc ~/
cp dotfiles/.gitconfig ~/

# ---------- FONTS ----------
echo "🔤 Installing Meslo Nerd Font"
mkdir -p ~/.local/share/fonts
wget -q https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.zip -O /tmp/meslo.zip
unzip -o /tmp/meslo.zip -d ~/.local/share/fonts
fc-cache -fv

# ---------- DESKTOP ----------
echo "🧠 Restoring Cinnamon layout"
dconf load / < dconf/cinnamon.ini

# ---------- VSCODE ----------
if command -v code >/dev/null; then
  echo "🧩 Restoring VS Code"
  mkdir -p ~/.config/Code/User
  cp vscode/settings.json ~/.config/Code/User/
  xargs -n 1 code --install-extension < vscode/extensions.txt
fi

echo "🎉 DONE!"
echo "➡️ LOG OUT & LOG BACK IN"
echo "➡️ Open terminal → Zsh + Oh My Zsh + theme restored"


#chmod +x install.sh
