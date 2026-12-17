return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    { "rcarriga/nvim-notify", opts = { background_colour = "#000000", fps = 120 } },
  },
  opts = { cmdline = { view = "cmdline_popup" } },
}
