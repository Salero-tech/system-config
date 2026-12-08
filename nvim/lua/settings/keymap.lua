-- Keymaps

vim.keymap.set("n", "<leader>n", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>N", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
--vim.keymap.set("n", "<leader>c", "<cmd>bd<CR>", { desc = "Close current buffer" })

-- highlight
vim.keymap.set("v", "<", "<gv", { desc = "Indent selection left"})
vim.keymap.set("v", ">", ">gv", { desc = "Indent selection right" })

-- keep centered
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

--global
vim.keymap.set("n", "<leader>sr", "<cmd>e!<CR>", { desc = "Reload file" })
vim.keymap.set("n", "<leader>ee", "<cmd>Ex<CR>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>ss", "<cmd>wall<CR>", { desc = "Save" })
vim.keymap.set("n", "<leader>sq", "<cmd>qa<CR>", { desc = "Close" })
vim.keymap.set("n", "<leader>sS", "<cmd>wqa<CR>", { desc = "Save and close" })
vim.keymap.set("n", "<leader>sQ", "<cmd>qa!<CR>", { desc = "Close without saving" })
vim.keymap.set("n", "<leader>z", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

--remaps
vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })
