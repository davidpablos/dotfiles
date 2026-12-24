local opt = vim.opt

-- Apariencia y números de línea
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.showmode = false -- ya lo muestra lualine
opt.pumheight = 10

-- Indentación limpia (2 espacios por defecto; autocmds ajusta 4 para Python/Java/Rust)
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.smartindent = true

-- Búsqueda inteligente
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Portapapeles del sistema (Wayland wl-copy en COSMIC) y ratón
opt.clipboard = "unnamedplus"
opt.mouse = "a"

-- Splits más intuitivos
opt.splitright = true
opt.splitbelow = true

-- Historial persistente de deshacer (sin ficheros swap molestos)
opt.undofile = true
opt.swapfile = false
opt.backup = false

-- Respuesta rápida
opt.updatetime = 250
opt.timeoutlen = 300
opt.confirm = true
