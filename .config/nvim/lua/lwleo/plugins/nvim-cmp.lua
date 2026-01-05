return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-buffer",           -- source that provides autocomplete text within the current buffer
    "hrsh7th/cmp-path",             -- source that provides autocomplete for file system path
    "L3MON4D3/LuaSnip",             -- snippet engine that provides ability to get snippet as part of the autocomplete
    "saadparwaiz1/cmp_luasnip",     -- autocompletion source for the snippets
    "rafamadriz/friendly-snippets", -- collection of useful snippets from different language
    "onsails/lspkind.nvim",         -- vs-code like pictograms on the autocomplete list
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")
    local lspkind = require("lspkind")

    -- loads vscode style snippets from installed plugins (e.g. friendly-snippets)
    require("luasnip.loaders.from_vscode").lazy_load()

    cmp.setup({
      completion = {
        completeopt = "menu,menuone,preview",
      },
      snippet = {
        -- lsp may suggest snippets as autocomplete, luasnip (engine) will expand any received snippet to further handle or understand the snippets
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-j>"] = cmp.mapping.select_next_item(),         -- next autocomplete recommendations
        ["<C-k>"] = cmp.mapping.select_prev_item(),         -- prevous autocomplete recommendations
        ["<C-f>"] = cmp.mapping.scroll_docs(4),             -- scroll forward the preview window
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),            -- scroll backward the preview window
        ["<C-Space>"] = cmp.mapping.complete(),             -- manually trigger to show autocomplete recommendations
        ["<C-e>"] = cmp.mapping.abort(),                    -- close completion window
        ["<CR>"] = cmp.mapping.confirm({ select = false }), -- enter button to select the autocomplete
      }),
      -- sources for autocomplete
      sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- lsp that are installed
        { name = "luasnip" },  -- snippets
        { name = "buffer" },   -- text within current buffer
        { name = "path" },     -- file system paths
      }),
      -- configure lspkind for vs-code like pictograms in autocomplete menu
      formatting = {
        format = lspkind.cmp_format({
          maxwidth = 50,
          ellipsis_char = "...",
        }),
      },
    })
  end
}
