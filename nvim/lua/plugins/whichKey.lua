-- Which-key
require("which-key").setup({
  spec = {
    { "<leader>e", group = "explorer" },
    { "<leader>f", group = "files/search" },
    { "<leader>g", group = "git" },
    { "<leader>l", group = "LSP" },
    { "<leader>s", group = "special/Config" },
    { "g", group = "go to" },
    { "gr", group = "LSP" },
  },
})