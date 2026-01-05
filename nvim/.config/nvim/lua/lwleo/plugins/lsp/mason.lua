return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    local mason = require("mason")
    local mason_lspconfig = require("mason-lspconfig")

    -- enabling mason and customize the icon
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      }
    })

    -- a bridge between mason and lspconfig to help setup lsp server
    mason_lspconfig.setup({
      -- ensure the following list of lsp servers are installed using mason
      ensure_installed = {
        "gopls",
        "golangci_lint_ls",
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "emmet_ls",
        "graphql",
        "lua_ls",
        "jsonls",
      },
      -- install configured servers automatically with lspconfig
      automatic_installation = true,
    })
  end
}
