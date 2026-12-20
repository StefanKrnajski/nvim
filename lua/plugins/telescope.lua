return {
  "nvim-telescope/telescope.nvim",
  lazy = false,
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
    { "<leader>fF", "<cmd>Telescope find_files hidden=true no_ignore=true<cr>", desc = "Find hidden files" },
    { "<leader>fw", "<cmd>Telescope live_grep<cr>", desc = "Grep files" },
    { "<leader>fg", "<cmd>Telescope live_grep_args<cr>", desc = "Grep files (args)" },
    { "<leader>fh", "<cmd>Telescope live_grep_args search_dirs=%:p:h<cr>", desc = "Grep files (current dir)" },
    { "<leader>fr", "<cmd>Telescope resume<cr>", desc = "Resume Telescope search" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
  },
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-live-grep-args.nvim",
  },
  config = function()
    require("telescope").load_extension("live_grep_args")
  end,
}
