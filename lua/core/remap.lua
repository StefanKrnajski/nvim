vim.g.mapleader = " "

-- Save
vim.keymap.set( "n", "<C-s>", "<cmd>w<cr>", { desc = "Save" } )

-- Indenting
vim.keymap.set( "v", "<", "<gv", { desc = "Indent line" } )
vim.keymap.set( "v", ">", ">gv", { desc = "Indent line" } )

-- Indenting
vim.keymap.set( "i", "jj", "<ESC>j", { desc = "Leave insert mode and go down" } )
vim.keymap.set( "i", "kk", "<ESC>k", { desc = "Leave insert mode and down down" } )

-- Macros
vim.keymap.set( "n", "<C-x>", "@@", { desc = "Repeat macro" } )

-- Window navigation
vim.keymap.set( "n", "<C-h>", "<C-w>h", { desc = "Navigate to upper window" } )
vim.keymap.set( "n", "<C-l>", "<C-w>l", { desc = "Navigate to lower window" } )
vim.keymap.set( "n", "<C-j>", "<C-w>j", { desc = "Navigate to left window" } )
vim.keymap.set( "n", "<C-k>", "<C-w>k", { desc = "Navigate to right window" } )

-- Copy to system clipboard
vim.keymap.set("n", "<C-c>", '"+yy', { desc = "Copy line to clipboard" })
vim.keymap.set("v", "<C-c>", '"+y', { desc = "Copy selection to clipboard" })

-- Paste from system clipboard
vim.keymap.set("n", "<C-v>", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set("v", "<C-v>", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set("i", "<C-v>", '<Escape>h<S-v>"+pi', { desc = "Paste from clipboard" })

-- Buffers
-- Terminals can send Ctrl-I as Tab, so leave plain Tab available for the jumplist.
vim.keymap.set( "n", "<Leader><Tab>", "<cmd>bnext<cr>", { desc = "Next buffer" } )
vim.keymap.set( "n", "<Leader><S-Tab>", "<cmd>bprev<cr>", { desc = "Previous buffer" } )
vim.keymap.set( "n", "<Leader>x", "<cmd>bd<cr>", { desc = "Delete buffer" } )
vim.keymap.set( "n", "<Leader>b", "<cmd>e#<cr>", { desc = "Previous buffer" } )

-- Tab manipulation
vim.keymap.set( "n", "<leader><S-h>", "<cmd> tabp <CR>", { desc = "Previous tab" } )
vim.keymap.set( "n", "<leader><S-j>", "<cmd> tabn <CR>", { desc = "Next tab" } )
vim.keymap.set( "n", "<leader>tn", "<cmd> tabnew <CR>", { desc = "New tab" } )
vim.keymap.set( "n", "<leader>tx", "<cmd> tabclose <CR>", { desc = "Close tab" } )

-- Numbers & relative numbers
vim.keymap.set( "n", "<leader>n", "<cmd> set nu! <CR>", { desc = "Toggle numbers" } )
vim.keymap.set( "n", "<leader>rn", "<cmd> set rnu! <CR>", { desc = "Toggle relative numbers" } )

-- Terminal mode
vim.keymap.set( "t", "<Escape>", "<C-\\><C-n>", { desc = "Exit terminal mode" } )
vim.keymap.set( "t", "<A-o>", "<C-\\><C-n>", { desc = "Exit terminal mode" } )

-- Navigating through change hunks
vim.keymap.set( "n", "<leader>h", "[c", { desc = "Go to the previous change hunk." } )
vim.keymap.set( "n", "<leader>j", "]c", { desc = "Go to the next change hunk." } )

-- LSP
vim.keymap.set( "n", "<A-e>", "<cmd> lua vim.lsp.buf.code_action() <CR>", { desc = "Code actions" } )
vim.keymap.set( "n", "<leader>cr", "<cmd> lua vim.lsp.buf.rename() <CR>", { desc = "Rename" } )
vim.keymap.set( "n", "gd", "<cmd> lua vim.lsp.buf.definition() <CR>", { desc = "Go to definition" } )
vim.keymap.set( "n", "gD", "<cmd> lua vim.lsp.buf.declaration() <CR>", { desc = "Go to declaration" } )
vim.keymap.set("n", "<leader>cf", "<cmd>lua vim.lsp.buf.format()<cr>", { desc = "Format document" })
vim.keymap.set("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<cr>", { desc = "Code actions" })
-- Go to definition (C#)
-- TODO: Figure out how to get this to work only in c# related files.
-- vim.keymap.set( "n", "gd", "<cmd> lua require(\"omnisharp_extended\").lsp_definitions() <CR>" )
