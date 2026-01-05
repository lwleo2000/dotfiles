return {
  "ahmedkhalf/project.nvim",
  config = function()
    require('project_nvim').setup {
      detection_methods = { "pattern", "lsp" },
      patterns = {
        "projects/*",
      },
      manual_mode = false,
      show_hidden = true,
    }
  end
}
