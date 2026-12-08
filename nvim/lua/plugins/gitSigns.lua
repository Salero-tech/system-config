-- Git signs
require("gitsigns").setup({
  signcolumn = true,
  numhl = true,
  linehl = false,
  current_line_blame = true,
})

vim.keymap.set("n", "<leader>gb", "<cmd>Gitsigns blame<CR>", {
  desc = "Git blame (split)",
})

