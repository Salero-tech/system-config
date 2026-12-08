-- Telescope
local git = require("utils.git")
local telescope = require("telescope")
local builtin = require("telescope.builtin")

telescope.setup({})
telescope.load_extension("fzf")
telescope.load_extension("ui-select")

-- Live grep only in git repo otherwise show error message
local function live_grep_git_only()
  builtin.live_grep({
    search_dirs = vim.fn.systemlist("git ls-files"),
  })
end

-- If LSP is available, show document symbols, otherwise show treesitter symbols
local function show_document_symbols()
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then
    builtin.lsp_document_symbols()
  else
    builtin.treesitter()
  end
end

-- Telescope keymaps
vim.keymap.set("n", "<leader>fF", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>ff", git.only(builtin.git_files), { desc = "Find git files" })
vim.keymap.set("n", "<leader>fs", git.only(live_grep_git_only), { desc = "Live grep string (git only)" })
vim.keymap.set("n", "<leader>fS", builtin.live_grep, { desc = "Live grep string" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "find in Buffers" })
vim.keymap.set("n", "<leader>fd", show_document_symbols, { desc = "Document symbols" })
vim.keymap.set("n", "<leader>fD", builtin.lsp_dynamic_workspace_symbols, { desc = "Workspace symbols" })
-- keybindings list
vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })

-- LSP keymaps
-- gr* = Neovim's built-in LSP prefix (grn rename, gra code action stay default)
vim.keymap.set("n", "grd", builtin.lsp_definitions, { desc = "Goto definition" })
vim.keymap.set("n", "grt", builtin.lsp_type_definitions, { desc = "Goto type definition" })
vim.keymap.set("n", "gri", builtin.lsp_implementations, { desc = "Goto implementation" })
vim.keymap.set("n", "grr", builtin.lsp_references, { desc = "Show references" })
vim.keymap.set("n", "<leader>fE", builtin.diagnostics, { desc = "Search workspace diagnostics (error)" })
vim.keymap.set("n", "<leader>fe", function()
  builtin.diagnostics({
    bufnr = 0,
  })
end, {
  desc = "Search file diagnostics (error)",
})
