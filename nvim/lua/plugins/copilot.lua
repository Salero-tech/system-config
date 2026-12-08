-- Copilot
require("copilot").setup({
  suggestion = {
    auto_trigger = true,
    keymap = {
      accept = "<C-l>",
      next = "<M-]>",
      prev = "<M-[>",
      dismiss = "<M-e>",
    },
  },
})

vim.keymap.set("n", "<leader>sc", "<cmd>Copilot toggle<CR>", {
  desc = "Toggle Copilot",
})

