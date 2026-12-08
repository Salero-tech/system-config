-- Tmux navigation
vim.keymap.set("n", "<A-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Navigate left" })
vim.keymap.set("n", "<A-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Navigate down" })
vim.keymap.set("n", "<A-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Navigate up" })
vim.keymap.set("n", "<A-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Navigate right" })