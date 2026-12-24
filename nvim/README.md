# Neovim Config (`nvim 0.13+` · `lazy.nvim` · Catppuccin Mocha)

Configuración modular, ligera y sin dependencias de Node en el arranque, diseñada para **Neovim 0.13+** y gestionada con GNU `stow` (`stow nvim`).

## Arquitectura

```text
.config/nvim/
├── init.lua                    # Mapleader (<Space>), carga base y bootstrap de lazy.nvim
└── lua/
    ├── config/
    │   ├── options.lua         # Opciones base (relativenumber, unnamedplus, undofile, splits)
    │   ├── keymaps.lua         # Atajos globales (Ctrl+S, Ctrl+hjkl, Shift+H/L, Visual J/K)
    │   └── autocmds.lua        # HighlightYank, vim.treesitter.start() nativo, indent por lenguaje
    └── plugins/
        ├── ui.lua              # catppuccin-mocha, lualine, bufferline, indent-blankline, which-key
        ├── editor.lua          # neo-tree, telescope (+ fzf-native), gitsigns, nvim-autopairs
        └── lsp.lua             # blink.cmp, mason, mason-lspconfig, nvim-lspconfig (API nativa 0.13)
```

## Requisitos recomendados en Arch Linux

```bash
sudo pacman -S --needed neovim git ripgrep fd gcc make unzip wl-clipboard ttf-jetbrains-mono-nerd
```

## Despliegue

```bash
cd ~/dotfiles
stow -v nvim
nvim   # lazy.nvim instala y compila todos los plugins automáticamente al primer arranque
```

## Atajos clave (`<leader>` = `Espacio`)

Pulsa **`Espacio`** en modo Normal para abrir el menú interactivo de **`which-key`**.

- **General:** `Ctrl+S` guardar · `<leader>qq` salir · `Esc` limpiar búsqueda · `gcc` comentar línea
- **Archivos y búsqueda:** `<leader>e` Neo-tree · `<leader>ff` Telescope archivos · `<leader>fg` Telescope grep (`rg`) · `<leader>fr` recientes · `<leader>fb` buffers
- **Ventanas y pestañas:** `Shift+H/L` cambiar buffer · `<leader>bd` cerrar buffer · `<leader>sv`/`<leader>sh` split · `Ctrl+h/j/k/l` foco
- **LSP (Python `pylsp`+`ruff` y Markdown `marksman` preinstalados; Bash automático al instalar `bash-language-server`):** `gd` definición · `gr` usos/referencias (Telescope) · `<leader>fs` símbolos del archivo · `<leader>fS` símbolos del proyecto · `K` hover · `<leader>rn` renombrar · `<leader>ca` acciones · `<leader>cf` formatear · `<leader>cd` diagnósticos
- **Git:** `]h`/`[h` navegar cambios · `<leader>gp` preview · `<leader>gr` reset · `<leader>gb` blame

## Mantenimiento

- `:Lazy` — gestionar/actualizar plugins (`U`)
- `:Mason` — instalar servidores LSP (ej. `lua-language-server`, `ruff`, `basedpyright`, `rust-analyzer`, `gopls`, `jdtls`)
- `:checkhealth` — diagnóstico rápido del entorno
