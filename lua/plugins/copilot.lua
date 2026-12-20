return {
  "github/copilot.vim",
  lazy = false,
  init = function()
    vim.g.copilot_no_tab_map = true
  end,
  keys = {
    { "<C-a>", "copilot#Accept('\\<CR>')", mode = "i", expr = true, replace_keycodes = false, desc = "Accept copilot suggestion" },
  },
}
