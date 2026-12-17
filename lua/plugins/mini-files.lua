return {
  "echasnovski/mini.files",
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
