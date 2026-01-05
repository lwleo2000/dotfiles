return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = {
    "nvim-lua/plenary.nvim",                                        -- contains collection of useful lua functions
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- to make the fuzzy find result sorting better
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local telescope = require("telescope")
    -- local builtin = require("telescope.builtin")
    local telescope_actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        sorting_strategy = "ascending",
        layout_config = {
          prompt_position = "top",
          horizontal = {
            preview_width = 0.5,
          },
        },
        mappings = {
          i = {
            ["<C-j>"] = telescope_actions.move_selection_next,                                     -- move to next result
            ["<C-k>"] = telescope_actions.move_selection_previous,                                 -- move to previous result
            ["<C-q>"] = telescope_actions.send_selected_to_qflist + telescope_actions.open_qflist, -- save selected result to quick fix list and open it
          },
        },
      },
    })

    telescope.load_extension("fzf")
    telescope.load_extension("projects")

    local keymap = vim.keymap

    keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>",
      { desc = "Fuzzy find filesc current working directory" })
    keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files in current session" })
    keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>",
      { desc = "Find string by live grep in current working directory" })
    keymap.set("n", "<leader>cb", "<cmd>Telescope current_buffer_fuzzy_find<cr>",
      { desc = "Fuzzy find string current buffer" })
    keymap.set("n", "<leader>ds", "<cmd>Telescope lsp_document_symbols<cr>",
      { desc = "Search symbols in the current buffer" })
    keymap.set("n", "<leader>ss", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>",
      { desc = "Search symbols in the current workspace" })
    keymap.set("n", "<leader>fp", "<cmd>Telescope projects<cr>",
      { desc = "Find projects" })
  end
}
