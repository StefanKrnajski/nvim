return {
  "chrisgrieser/nvim-scissors",
  lazy = false,
  keys = {
    { "<leader>se", function() require("scissors").editSnippet() end, desc = "Edit snippet" },
    { "<leader>sa", function() require("scissors").addNewSnippet() end, desc = "Add new snippet", mode = { "n", "x" } },
  },
	dependencies = "nvim-telescope/telescope.nvim",
	opts = {
		snippetDir = "~/nvim-snippets/",
	},
}
