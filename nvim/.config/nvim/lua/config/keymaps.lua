local map = vim.keymap.set

-- Guardar y salir rápido
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Guardar archivo" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Salir de Neovim" })

-- Limpiar resaltado de búsqueda con Esc
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar búsqueda" })

-- Navegar entre ventanas/splits con Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana inferior" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana superior" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana derecha" })

-- Redimensionar ventanas con Ctrl + Flechas
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Aumentar altura" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Reducir altura" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Reducir ancho" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Aumentar ancho" })

-- Buffers (pestañas superiores)
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Buffer siguiente" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Cerrar buffer actual" })

-- Mover líneas seleccionadas arriba/abajo en modo Visual (como Alt+Flechas en VS Code)
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Mover selección abajo" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Mover selección arriba" })

-- Mantener selección al indentar
map("v", "<", "<gv", { desc = "Reducir indentación" })
map("v", ">", ">gv", { desc = "Aumentar indentación" })

-- Centrar pantalla al saltar arriba/abajo o buscar
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Splits rápidos
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })

-- Diagnósticos LSP
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Ver diagnóstico flotante" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Diagnóstico anterior" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Diagnóstico siguiente" })
