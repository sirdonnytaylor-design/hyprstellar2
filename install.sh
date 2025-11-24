#!/bin/bash

# Hyprstellar2 Dotfiles Installer for CachyOS
echo "🚀 Installing Hyprstellar2 Dotfiles..."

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
rm -rf hyprstellar2-dotfiles
git clone https://github.com/sirdonnytaylor-design/hyprstellar2.git hyprstellar2-dotfiles
cd hyprstellar2-dotfiles

# Copy configs
echo "📋 Copying configurations..."
cp -r .config/* ~/.config/ 2>/dev/null || true

# Set proper permissions
echo "🔧 Setting permissions..."
find ~/.config/hypr/scripts/ -type f -name "*.sh" 2>/dev/null -exec chmod +x {} \; || true
find ~/.config/waybar/scripts/ -type f -name "*.sh" 2>/dev/null -exec chmod +x {} \; || true

# Create necessary directories
echo "📁 Creating directories..."
mkdir -p ~/Pictures/Screenshots
mkdir -p ~/.local/share/fonts

# Enable user services
echo "⚡ Enabling services..."
systemctl --user daemon-reload 2>/dev/null || true
systemctl --user enable swayidle.service 2>/dev/null || true

echo "✅ Hyprstellar2 Dotfiles installed successfully!"
echo "🔄 Reboot or run 'Hyprland' to start your new desktop environment!"
