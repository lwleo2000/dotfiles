return {
  "EdenEast/nightfox.nvim",
  priority = 1000,
  config = function()
    local transparent = true

    require("nightfox").setup({
      options = {
        transparent = transparent,
      },
    })

    -- vim command to load colorscheme
    vim.cmd("colorscheme nightfox")
  end
}
