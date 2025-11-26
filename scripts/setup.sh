#!/usr/bin/env bash

# Garuda Hyprland NixOS Setup Script

echo "Setting up Hyprland NixOS configuration..."

# Create necessary directories
mkdir -p ~/.config/hypr
mkdir -p ~/.config/waybar
mkdir -p ~/.config/dunst
mkdir -p ~/.config/wofi

# Copy configuration files
cp -r config/hypr/* ~/.config/hypr/
cp -r config/waybar/* ~/.config/waybar/
cp -r config/dunst/* ~/.config/dunst/
cp -r config/wofi/* ~/.config/wofi/

echo "Configuration files copied successfully!"
echo ""
echo "To apply the NixOS configuration:"
echo "  sudo nixos-rebuild switch --flake .#hostname"
echo ""
echo "To apply Home Manager configuration:"
echo "  home-manager switch --flake .#user"