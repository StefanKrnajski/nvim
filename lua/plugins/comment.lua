return {
  "numToStr/Comment.nvim",
  lazy = false,
  keys = {
    { "<leader>/", "<cmd>lua require('Comment.api').toggle.linewise.current() <CR>", desc = "Toggle comment" },
    { "<leader>/", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode()) <CR>", desc = "Toggle comment", mode = "v" },
  },
  config = function(_, opts)
    require("Comment").setup(opts)
  end,
}
