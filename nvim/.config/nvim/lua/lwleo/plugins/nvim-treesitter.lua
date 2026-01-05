return {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPre", "BufNewFile" },
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    local treesitter = require("nvim-treesitter.configs")

    treesitter.setup({
      highlight = {
        enable = true, -- enable syntax highlighting
      },
      indent = { enable = true }, -- enable indentation
      autotag = {
        enable = true, -- enable autotagging (with nvim-ts-autotag)
      },
      ensure_installed = {
        "go",
        "gomod",
        "gowork",
        "lua",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "json",
        "yaml",
        "vim",
        "markdown",
        "markdown_inline",
        "graphql",
        "lua",
        "dockerfile",
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<C-space>",
          node_incremental = "<C-space>",
          scope_incremental = false,
          node_decremental = "<bs>",
        },
      },
    })
  end
}
