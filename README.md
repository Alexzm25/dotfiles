# dotfiles

Configuración de NixOS (flake) + Home Manager.

```
flake.nix                       # entradas (nixpkgs 26.11, home-manager) y host
hosts/nixos/configuration.nix   # sistema
hosts/nixos/hardware-configuration.nix
home/koune_z.nix                # usuario (Home Manager)
```

## Aplicar

```sh
sudo nixos-rebuild switch --flake ~/Projects/dotfiles#nixos
```

## Actualizar

```sh
nix flake update && sudo nixos-rebuild switch --flake ~/Projects/dotfiles#nixos
```
