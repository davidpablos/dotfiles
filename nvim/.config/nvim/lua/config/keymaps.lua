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

-- Buffers (pestañas superiores) — cerrar buffer sin cerrar el split ni neo-tree
local function smart_bdelete()
  local buf = vim.api.nvim_get_current_buf()
  if not vim.bo[buf].buflisted then
    return
  end
  if vim.bo[buf].modified then
    local choice = vim.fn.confirm(("¿Guardar cambios en %s?"):format(vim.fn.bufname(buf)), "&Sí\n&No\n&Cancelar")
    if choice == 1 then
      vim.cmd.write()
    elseif choice ~= 2 then
      return
    end
  end

  local alt = vim.fn.bufnr("#")
  if alt <= 0 or alt == buf or not vim.api.nvim_buf_is_valid(alt) or not vim.bo[alt].buflisted then
    alt = nil
    for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
      if info.bufnr ~= buf then
        alt = info.bufnr
        break
      end
    end
  end
  if not alt then
    alt = vim.api.nvim_create_buf(true, false)
  end

  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_set_buf(win, alt)
  end
  if vim.api.nvim_buf_is_valid(buf) then
    vim.api.nvim_buf_delete(buf, { force = true })
  end
end

map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Buffer siguiente" })
map("n", "<leader>bd", smart_bdelete, { desc = "Cerrar pestaña (mantener ventana)" })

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
