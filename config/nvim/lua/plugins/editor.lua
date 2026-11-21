return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "bibtex", "lua", "vim", "vimdoc", "markdown" },
        auto_install = false,
        highlight = {
          enable = true,
          disable = { "latex" }, -- VimTeX maneja el resaltado y conceal de LaTeX
        },
        indent = { enable = true },
      })
    end,
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    "echasnovski/mini.pick",
    version = false,
    keys = {
      { "<leader>ff", function() require("mini.pick").builtin.files() end, desc = "Buscar archivos" },
      { "<leader>fg", function() require("mini.pick").builtin.grep_live() end, desc = "Buscar texto (grep)" },
      { "<leader>fb", function() require("mini.pick").builtin.buffers() end, desc = "Buscar buffers" },
    },
    opts = {},
  },
}
