return {
  "lewis6991/gitsigns.nvim",
  lazy = false,
  keys = {
    { "<leader>gb", "<cmd> lua require('gitsigns').blame_line{ full = true } <CR>", desc = "Blame line" },
    { "<leader>gd", "<cmd> lua require('gitsigns').diffthis( '@^' ) <CR>", desc = "Diff current line" },
    { "<leader>gtb", "<cmd> lua require('gitsigns').toggle_current_line_blame() <CR>", desc = "Toggle current line blame" },
    { "<leader>gtd", "<cmd> lua require('gitsigns').toggle_deleted() <CR>", desc = "Toggle deleted lines" },
    { "<leader>gph", "<cmd> lua require('gitsigns').preview_hunk() <CR>", desc = "Preview hunk" },
  },
  config = function ()
    require("gitsigns").setup{}
  end,
}
