return {
  "numToStr/Comment.nvim",
  event = { "BufReadPre", "BufNewFile" },
  -- if set to true, lazy will automatically runs require("Comment").setup(). This is useful when no extra config is needed.
  config = true,
}
