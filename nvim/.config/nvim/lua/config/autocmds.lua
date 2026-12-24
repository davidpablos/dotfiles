local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Resaltar brevemente el texto copiado (yank)
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 180 })
  end,
})

-- Activar treesitter nativo en cualquier lenguaje que tenga parser disponible
autocmd("FileType", {
  group = augroup("NativeTreesitter", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})

-- 4 espacios para Python, Java, Rust y Go
autocmd("FileType", {
  group = augroup("FourSpaceIndent", { clear = true }),
  pattern = { "python", "java", "rust", "go" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})

-- Wrap suave y ortografía desactivada en Markdown
autocmd("FileType", {
  group = augroup("MarkdownWrap", { clear = true }),
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

-- Cerrar ventanas auxiliares (help, qf, man) con 'q'
autocmd("FileType", {
  group = augroup("QuickClose", { clear = true }),
  pattern = { "help", "qf", "man", "checkhealth", "lspinfo" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
  end,
})
