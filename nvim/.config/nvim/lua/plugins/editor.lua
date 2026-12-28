return {
  -- Explorador lateral estilo VS Code (<Space>e)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Abrir/cerrar explorador" },
      { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Enfocar explorador" },
    },
    opts = {
      close_if_last_window = true,
      filesystem = {
        follow_current_file = { enabled = true },
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = true,
        },
      },
      window = { width = 32 },
    },
  },

  -- Buscador fuzzy ultrarrápido (Telescope + fzf-native + ripgrep)
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto (ripgrep)" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers abiertos" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Archivos recientes" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Ayuda de Neovim" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          prompt_prefix = "   ",
          selection_caret = " ❯ ",
          layout_config = { prompt_position = "top" },
          sorting_strategy = "ascending",
          file_ignore_patterns = { "^.git/", "node_modules/", "target/" },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- Indicadores Git inline en el margen izquierdo
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("n", "]h", gs.next_hunk, "Siguiente cambio Git")
        map("n", "[h", gs.prev_hunk, "Cambio Git anterior")
        map("n", "<leader>gp", gs.preview_hunk, "Previsualizar cambio Git")
        map("n", "<leader>gr", gs.reset_hunk, "Deshacer cambio Git")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Git blame de línea")
      end,
    },
  },

  -- Autocierre de paréntesis, llaves y comillas
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Renderizado visual de Markdown en vivo (títulos, tablas, bloques, checkboxes)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Alternar renderizado Markdown" },
    },
    opts = {
      completions = { blink = { enabled = true } },
      heading = { sign = false },
      code = { sign = false, width = "block", right_pad = 2 },
    },
  },
}
