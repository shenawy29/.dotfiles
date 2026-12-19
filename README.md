# dotfiles

My NeoVim config, WezTerm config, NixOS + Home Manager setup, and resume.

![image](https://github.com/user-attachments/assets/b341931b-2dd5-4287-bdba-8d64b7d9310d)

## Layout

| Path | What it is |
| --- | --- |
| `nvim/` | Neovim config (copy to `~/.config/nvim`) |
| `.wezterm.lua` | WezTerm config (copy to `~/.wezterm.lua`) |
| `nixos/` | Full NixOS flake: `configuration.nix`, `home.nix`, `flake.nix`, hardware config, Hyprland Lua config, custom packages, patches, wallpaper |
| `resume/` | LaTeX resume source, built PDFs, and the `devenv` build environment |

The zsh configuration lives in `nixos/home.nix` under `programs.zsh`; Home Manager
generates `~/.config/zsh/.zshrc`, `.zshenv`, and `.zprofile` from it.

## Restoring

### NixOS

Copy `nixos/` to `/etc/nixos` and rebuild:

```sh
sudo cp -r nixos/* /etc/nixos/
sudo nixos-rebuild switch --flake /etc/nixos#nixos
```

### Neovim

```sh
mkdir -p ~/.config
cp -r nvim ~/.config/nvim
```

### WezTerm

```sh
cp .wezterm.lua ~/.wezterm.lua
```

### Resume

```sh
cd resume
devenv shell -- build:min
```
