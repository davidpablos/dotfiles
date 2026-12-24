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

  -- Gestor de servidores LSP / linters (:Mason)
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = { border = "rounded" },
    },
  },

  -- Puente automático Mason <-> LSP nativo de Neovim 0.13 + Telescope
  {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Atajos de navegación semántica con vista previa en Telescope al adjuntar LSP
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
        callback = function(ev)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
          end
          map("gd", "<cmd>Telescope lsp_definitions<cr>", "Ir a definición (Telescope)")
          map("gD", vim.lsp.buf.declaration, "Ir a declaración")
          map("gr", "<cmd>Telescope lsp_references<cr>", "Ver todos los usos/referencias (Telescope)")
          map("gi", "<cmd>Telescope lsp_implementations<cr>", "Ver implementaciones (Telescope)")
          map("<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", "Símbolos del archivo (funciones/clases)")
          map("<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", "Símbolos de todo el proyecto")
          map("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Documentación flotante")
          map("<leader>rn", vim.lsp.buf.rename, "Renombrar símbolo en el proyecto")
          map("<leader>ca", vim.lsp.buf.code_action, "Acciones de código (quick fix)")
          map("<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Formatear archivo")
        end,
      })

      -- Aplicar capacidades de blink.cmp a todos los LSPs
      vim.lsp.config("*", { capabilities = capabilities })

      -- Desactivar linters redundantes de pylsp (ruff hace linting/formateo mucho más rápido)
      vim.lsp.config("pylsp", {
        settings = {
          pylsp = {
            plugins = {
              pycodestyle = { enabled = false },
              pyflakes = { enabled = false },
              mccabe = { enabled = false },
              autopep8 = { enabled = false },
              yapf = { enabled = false },
            },
          },
        },
      })

      -- Servidores preinstalados sin depender de Node (Python + Markdown)
      require("mason-lspconfig").setup({
        ensure_installed = { "ruff", "pylsp", "marksman" },
        automatic_enable = true,
      })

      -- Bash LSP: se activa automáticamente en cuanto instales 'bash-language-server' (pacman)
      if vim.fn.executable("bash-language-server") == 1 then
        vim.lsp.enable("bashls")
      end
    end,
  },
}
