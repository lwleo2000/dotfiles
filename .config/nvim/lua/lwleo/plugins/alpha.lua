return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VimEnter",
  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    dashboard.section.header.val = {
      [[██╗  ██╗██╗       ██╗     ██╗    ██╗██╗     ███████╗ ██████╗ ]],
      [[██║  ██║██║       ██║     ██║    ██║██║     ██╔════╝██╔═══██╗]],
      [[███████║██║       ██║     ██║ █╗ ██║██║     █████╗  ██║   ██║]],
      [[██╔══██║██║       ██║     ██║███╗██║██║     ██╔══╝  ██║   ██║]],
      [[██║  ██║██║▄█╗    ███████╗╚███╔███╔╝███████╗███████╗╚██████╔╝]],
      [[╚═╝  ╚═╝╚═╝╚═╝    ╚══════╝ ╚══╝╚══╝ ╚══════╝╚══════╝ ╚═════╝ ]],
      [[                                                             ]],
    }

    dashboard.section.header.opts.h1 = "Keyword"

    dashboard.section.buttons.val = {
      dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
      dashboard.button("SPC ff", "󰱼  Find file", "<cmd>Telescope find_files<CR>"),
      dashboard.button("SPC fs", "  Find string", "<cmd>Telescope live_grep<CR>"),
      dashboard.button("SPC fp", "󰥨  Find project", "<cmd>Telescope projects<CR>"),
    }

    alpha.setup(dashboard.config)
  end
}
