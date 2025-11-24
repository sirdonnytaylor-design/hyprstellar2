#!/bin/bash

# Sir Donny Taylor's Dotfiles Installer for CachyOS
echo "🚀 Installing Sir Donny Taylor's Dotfiles..."

# Update system
sudo pacman -Syu --noconfirm

# Install required packages for Hyprland setup
sudo pacman -S --noconfirm hyprland waybar rofi kitty swaylock swaync dunst polkit-kde-agent qt5ct qt6ct kvantum papirus-icon-theme

# Backup existing configs
echo "📦 Backing up existing configs..."
mkdir -p ~/dotfiles_backup
[ -d ~/.config/hypr ] && mv ~/.config/hypr ~/dotfiles_backup/
[ -d ~/.config/waybar ] && mv ~/.config/waybar ~/dotfiles_backup/
[ -d ~/.config/rofi ] && mv ~/.config/rofi ~/dotfiles_backup/
[ -d ~/.config/kitty ] && mv ~/.config/kitty ~/dotfiles_backup/

# Download and extract dotfiles
echo "📥 Downloading dotfiles..."
cd /tmp
rm -rf sir-donny-taylor-dotfiles
git clone https://github.com/sir-donny-taylor/dotfiles.git sir-donny-taylor-dotfiles
cd sir-donny-taylor-dotfiles

# Copy configs
echo "📋 Copying configurations..."
cp -r .config/* ~/.config/

# Set proper permissions
echo "🔧 Setting permissions..."
chmod +x ~/.config/hypr/scripts/* 2>/dev/null || true
chmod +x ~/.config/waybar/scripts/* 2>/dev/null || true

# Create necessary directories
echo "📁 Creating directories..."
mkdir -p ~/Pictures/Screenshots
mkdir -p ~/.local/share/fonts

# Enable user services
echo "⚡ Enabling services..."
systemctl --user daemon-reload
systemctl --user enable swayidle.service 2>/dev/null || true

echo "✅ Dotfiles installed successfully!"
echo "🔄 Reboot or run 'Hyprland' to start your new desktop environment!"
