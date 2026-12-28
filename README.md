# dotfiles (Arch Linux · COSMIC · GNU Stow)

Configuraciones de usuario (`$HOME`) del host gestionadas con **GNU `stow`** en una sola rama **`main`** modular por paquetes.

> Las ramas `jakoolit`, `gentoolit` y `ml4w` se conservan como histórico de configuraciones anteriores de Hyprland.  
> Las configuraciones de sistema (`/etc`, `/boot`) viven aparte en `arch-installer`, no aquí.

## Paquetes disponibles en `main`

| Paquete | Qué enlaza en `$HOME` |
| :--- | :--- |
| `zsh` | `~/.zshrc` |
| `starship` | `~/.config/starship.toml` |
| `kitty` | `~/.config/kitty/kitty.conf` |
| `tmux` | `~/.tmux.conf` (Catppuccin Mocha, `Ctrl+a`, modo copia Vim + `wl-copy`) |
| `yazi` | `~/.config/yazi/yazi.toml` (menú *Abrir con…* con `nvim`, `code`, `glow`, `vlc`, `loupe`, `papers`) |
| `btop` | `~/.config/btop/btop.conf` |
| `nvim` | `~/.config/nvim/` (`lazy.nvim`, Catppuccin Mocha, Telescope, Neo-tree, Which-key, Blink.cmp, Mason/LSP) |
| `vscode` | `~/.config/Code - OSS/User/settings.json` (Catppuccin Mocha, `zsh`, limpio y sin telemetría) |
| `cosmic` | Atajos (`Shortcuts/v1/custom`), compositor (`CosmicComp`), paneles/dock, tema oscuro, reloj y workspaces en `~/.config/cosmic/` |

## Uso (instalación o adopción segura)

```bash
# 1. Instalar GNU stow (Arch Linux)
sudo pacman -S --needed stow

# 2. Clonar en ~/dotfiles (rama main)
git clone git@github.com:davidpablos/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 3. Aplicar de forma segura (hace backup automático de ficheros previos antes de enlazar)
./apply-stow.sh
```

O manualmente paquete a paquete:

```bash
cd ~/dotfiles
stow -v zsh starship kitty tmux yazi btop cosmic nvim vscode
```

Para deshacer un paquete (quitar symlinks):

```bash
cd ~/dotfiles
stow -D -v kitty
```
