-- Harpoon
local harpoon = require("harpoon")
harpoon:setup({
  settings = {
    save_on_toggle = true,
    sync_on_ui_close = true,
  },
})

vim.keymap.set("n", "<leader>a", function()
  harpoon:list():add()
end, { desc = "Add file to Harpoon" })

vim.keymap.set("n", "<leader>eh", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Show Harpoon list" })

vim.keymap.set("n", "<M-q>", function()
  harpoon:list():select(1)
end, { desc = "Harpoon file 1" })

vim.keymap.set("n", "<M-w>", function()
  harpoon:list():select(2)
end, { desc = "Harpoon file 2" })

vim.keymap.set("n", "<M-e>", function()
  harpoon:list():select(3)
end, { desc = "Harpoon file 3" })

vim.keymap.set("n", "<M-r>", function()
  harpoon:list():select(4)
end, { desc = "Harpoon file 4" })

vim.keymap.set("n", "<M-t>", function()
  harpoon:list():select(5)
end, { desc = "Harpoon file 5" })

vim.keymap.set("n", "<leader>fh", "<cmd>Telescope harpoon marks<CR>", {
  desc = "Search Harpoon marks",
})
