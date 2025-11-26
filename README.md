# Hyprland NixOS Configuration

A comprehensive Hyprland and NixOS configuration inspired by Garuda Linux Hyprland edition.

## Features

- **Hyprland** window manager with full NixOS integration
- **Home Manager** for user-level configuration
- **Garuda-inspired** theming and utilities
- **Modular** configuration structure
- **Pre-configured** applications and tools

## Quick Start

1. Clone this repository:
```bash
git clone <repository-url>
cd hyprland-nixos
```

2. Build and switch to the configuration:
```bash
sudo nixos-rebuild switch --flake .#hostname
```

3. For home-manager only:
```bash
home-manager switch --flake .#user
```

## Structure

```
.
├── config/
│   ├── hypr/          # Hyprland configuration
│   ├── nixos/         # NixOS system configuration
│   └── home-manager/  # Home Manager user configuration
├── modules/           # Custom Nix modules
├── scripts/           # Utility scripts
└── assets/            # Wallpapers, icons, etc.
```

## Customization

- Edit `config/hypr/hyprland.conf` for Hyprland settings
- Modify `config/nixos/configuration.nix` for system configuration
- Update `config/home-manager/home.nix` for user packages and settings

## Requirements

- NixOS with flakes enabled
- Home Manager
- Git

## License

MIT