-- Undo tree
vim.g.undotree_SetFocusWhenToggle = 1

vim.keymap.set("n", "<leader>su", "<cmd>UndotreeToggle<CR>", {
  desc = "Toggle undo tree",
})