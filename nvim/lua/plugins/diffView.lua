-- Diffview
require("diffview").setup({})

vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewToggle<CR>", {
  desc = "Toggle Git diff",
})

vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory<CR>", {
  desc = "Git history",
})

vim.keymap.set("n", "<leader>gf", "<cmd>DiffviewFileHistory %<CR>", {
  desc = "Current file history",
})
