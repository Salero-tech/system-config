-- Flash
require("flash").setup({
  modes = {
    search = {
      enabled = true,
    },
    char = {
      enabled = true,
    },
  },
})

vim.keymap.set({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, {
  desc = "Flash jump",
})
