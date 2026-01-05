return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local lualine = require("lualine")
    local lazy_status = require("lazy.status") -- to configure lazy pending updates count

    lualine.setup({
      options = {
        icons_enabled = true,
        theme = "nightfox",
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
      },
      sections = {
        lualine_x = {
          {
            lazy_status.updates,
            cond = lazy_status.has_updates,
            color = { fg = "#17E8C6" },
          },
          { "encoding" },
          { "filetype" },
        },
        lualine_c = {
          {
            'filename',
            path = 2,
          }
        }
      },
      extensions = { "fugitive", "quickfix" }
    })
  end
}
