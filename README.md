# dotfiles

My NeoVim and WezTerm configs.

![image](https://github.com/user-attachments/assets/b341931b-2dd5-4287-bdba-8d64b7d9310d)

## Layout

| Path | What it is |
| --- | --- |
| `nvim/` | Neovim config (copy to `~/.config/nvim`) |
| `.wezterm.lua` | WezTerm config (copy to `~/.wezterm.lua`) |

## Restoring

### Neovim

```sh
mkdir -p ~/.config
cp -r nvim ~/.config/nvim
```

### WezTerm

```sh
cp .wezterm.lua ~/.wezterm.lua
```
