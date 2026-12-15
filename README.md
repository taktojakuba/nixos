# NixOS Configuration

Personal NixOS and Home Manager configuration for two hosts:

- `thinknix` - ThinkPad-style system with Sway disabled, NVIDIA disabled, and a custom kernel configuration.
- `nixasus` - ASUS system with Sway, NVIDIA, Docker, ASUS services, and gaming enabled.

The configuration uses a Nix flake to combine shared modules with host-specific hardware and software settings.

## Repository structure

```text
.
├── flake.nix
├── .gitignore
├── home
│   ├── default.nix
│   ├── stylix.nix
│   ├── desktop
│   │   ├── default.nix
│   │   ├── gtk.nix
│   │   ├── qt.nix
│   │   └── programs
│   │       ├── btop.nix
│   │       ├── firefox.nix
│   │       ├── nvf.nix
│   │       ├── rofi.nix
│   │       ├── tmux.nix
│   │       └── ...
│   ├── hosts
│   │   ├── nixasus.nix
│   │   └── thinknix.nix
│   └── shell
│       ├── default.nix
│       ├── fish
│       │   ├── aliases.nix
│       │   ├── default.nix
│       │   └── functions.nix
│       └── zoxide.nix
├── hosts
│   ├── nixasus
│   │   ├── configuration.nix
│   │   ├── disk.nix
│   │   ├── hardware-configuration.nix
│   │   ├── kernel.nix
│   │   └── kernel.config
│   └── thinknix
│       ├── configuration.nix
│       ├── hardware-configuration.nix
│       ├── kernel.nix
│       └── kernel.config
└── modules
    ├── default.nix
    ├── desktop
    │   ├── default.nix
    │   ├── audio.nix
    │   ├── display.nix
    │   ├── fonts.nix
    │   ├── sway.nix
    │   └── wayland.nix
    ├── programs
    │   ├── default.nix
    │   ├── apps.nix
    │   ├── dev.nix
    │   └── games.nix
    ├── services
    │   ├── default.nix
    │   ├── asus.nix
    │   ├── docker.nix
    │   ├── firewall.nix
    │   └── flatpak.nix
    └── system
        ├── default.nix
        ├── bootloader.nix
        ├── hardware.nix
        ├── locale.nix
        ├── networking.nix
        ├── nix.nix
        ├── nvidia.nix
        ├── power.nix
        ├── shell.nix
        ├── user.nix
        └── version.nix
```

## Key areas

- `flake.nix` declares the unstable `nixpkgs` input and defines both NixOS and Home Manager configurations.
- `hosts/<host>/` contains the entry point and machine-specific hardware, disk, kernel, and feature settings.
- `modules/` contains reusable system modules for desktop environments, applications, services, boot, hardware, networking, and power management.
- `home/` contains shared and host-specific Home Manager settings, including desktop integration, shell configuration, themes, and user programs.
- `home/stylix.nix` configures system-wide theming through Stylix.
- Custom packages and integrations are imported through flake inputs such as `weebwl`, `justfetch`, `justmanage`, `ytm`, nvf, and nix-flatpak.

## Applying the configuration

Switch to a host's NixOS configuration:

```bash
sudo nixos-rebuild switch --flake .#thinknix
# or
sudo nixos-rebuild switch --flake .#nixasus
```

Apply the matching Home Manager configuration:

```bash
home-manager switch --flake .#kuba@thinknix
# or
home-manager switch --flake .#kuba@nixasus
```

