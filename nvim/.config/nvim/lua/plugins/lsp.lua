return {
  -- Autocompletado ultrarrápido moderno (sin dependencias de Node)
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    opts = {
      keymap = {
        preset = "super-tab",
        ["<CR>"] = { "accept", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
  },

  -- Gestor de servidores LSP / linters (:Mason para instalar los que necesites)
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = { border = "rounded" },
    },
  },

  -- Puente automático Mason <-> LSP nativo de Neovim 0.13
  {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Atajos estándar cuando se adjunta cualquier servidor LSP
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
        callback = function(ev)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
          end
          map("gd", vim.lsp.buf.definition, "Ir a definición")
          map("gD", vim.lsp.buf.declaration, "Ir a declaración")
          map("gr", vim.lsp.buf.references, "Ver referencias")
          map("gi", vim.lsp.buf.implementation, "Ir a implementación")
          map("K", vim.lsp.buf.hover, "Documentación flotante")
          map("<leader>rn", vim.lsp.buf.rename, "Renombrar símbolo")
          map("<leader>ca", vim.lsp.buf.code_action, "Acciones de código")
          map("<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Formatear archivo")
        end,
      })

      -- Aplicar capacidades de blink.cmp a todos los LSPs habilitados
      vim.lsp.config("*", { capabilities = capabilities })

      require("mason-lspconfig").setup({
        ensure_installed = {}, -- Instala bajo demanda con :Mason (p.ej. lua_ls, ruff, rust_analyzer, bashls, jdtls)
        automatic_enable = true,
      })
    end,
  },
}
