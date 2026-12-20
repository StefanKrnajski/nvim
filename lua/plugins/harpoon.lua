return {
  "ThePrimeagen/harpoon",
  lazy = false,
  keys = {
    { "<A-m>", "<cmd> lua require(\"harpoon.mark\").add_file() <CR>", desc = "Add file to harpoon." },
    { "<A-h>", "<cmd> lua require(\"harpoon.ui\").toggle_quick_menu() <CR>", desc = "Toggle the harpoon quick menu." },
    { "<A-j>", "<cmd> lua require(\"harpoon.ui\").nav_prev() <CR>", desc = "Previous harpoon navigation." },
    { "<A-k>", "<cmd> lua require(\"harpoon.ui\").nav_next() <CR>", desc = "Next harpoon navigation." },
  },
}
