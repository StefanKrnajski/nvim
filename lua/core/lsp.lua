vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my.lsp', {}),
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/implementation') then
      -- Create a keymap for vim.lsp.buf.implementation ...
      vim.keymap.set( "n", "gi", "<cmd> lua vim.lsp.buf.implementation() <CR>", { buffer = ev.buf, desc = "Go to implementation" } )
    end

    if not vim.b[ev.buf].lsp_format_on_save then
      vim.b[ev.buf].lsp_format_on_save = true
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('my.lsp', {clear=false}),
        buffer = ev.buf,
        callback = function()
          local clients = vim.lsp.get_clients({ bufnr = ev.buf })
          local formatters = vim.tbl_filter(function(c)
            return c:supports_method('textDocument/formatting')
              and not c:supports_method('textDocument/willSaveWaitUntil')
          end, clients)
          if vim.bo[ev.buf].filetype == 'python' then
            for _, c in ipairs(formatters) do
              if c.name == 'ruff' then
                vim.lsp.buf.format({ bufnr = ev.buf, id = c.id, timeout_ms = 1000 })
                return
              end
            end
          end
          if formatters[1] then
            vim.lsp.buf.format({ bufnr = ev.buf, id = formatters[1].id, timeout_ms = 1000 })
          end
        end,
      })
    end
  end,
})

vim.lsp.config("lua_ls", {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { { ".luarc.json", ".luarc.jsonc" }, ".git" },
  settings = { Lua = {
    runtime = { version = "LuaJIT" },
    diagnostics = { globals = { "vim" } },
    workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
    telemetry = { enable = false },
  } },
})
vim.lsp.enable("lua_ls")

vim.lsp.config("clangd", {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "cuda", "objc", "objcpp", "h", "hpp", "hxx", "hh", "h++", "inl", "ipp", "tpp", "h.in" },
  root_markers = { { ".clangd", ".clang-tidy", ".clang-format", "compile_commands.json", "compile_flags.txt" }, ".git" },
})
vim.lsp.enable("clangd")

vim.lsp.config("basedpyright", {
  cmd = { "uvx", "--from", "basedpyright", "basedpyright-langserver", "--stdio" },
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
  filetypes = { "python" },
})
vim.lsp.enable("basedpyright")

vim.lsp.config("ruff", {
  cmd = { "uv", "tool", "run", "ruff", "server" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
  filetypes = { "python" },
})
vim.lsp.enable("ruff")
