local function mini_files_path()
  local path = vim.api.nvim_buf_get_name(0)
  if path ~= "" and vim.uv.fs_stat(path) then return path end
end

return {
  "echasnovski/mini.files",
  lazy = false,
  keys = {
    { "<leader>e", function()
      local files = require("mini.files")
      if not files.close() then files.open(mini_files_path()) end
    end, desc = "Toggle mini.files" },
    { "<leader>E", function()
      local files = require("mini.files")
      files.close()
      files.open(mini_files_path(), false)
    end, desc = "Reset and open mini.files" },
  },
  version = false,
  config = function()
    require("mini.files").setup()
    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesWindowUpdate",
      callback = function(args)
        local win = args.data.win_id
        if not vim.api.nvim_win_is_valid(win) then return end
        local lines, columns = vim.o.lines, vim.o.columns
        if lines < 70 or lines / columns < 0.45 then return end
        local config = vim.api.nvim_win_get_config(win)
        config.row = math.max(0, lines - config.height - 3)
        vim.api.nvim_win_set_config(win, config)
      end,
    })
  end,
}
