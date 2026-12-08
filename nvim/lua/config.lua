-- theme stuff
vim.opt.termguicolors = true
require("nvim-theme-matugen")

-- settings
require("settings.settings")
require("settings.keymap")

--plugins
require("plugins.telescop")
require("plugins.whichKey")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.tmuxNav")
require("plugins.undoTree")
require("plugins.completion")
require("plugins.comments")
require("plugins.colorBraces")
require("plugins.flash")
require("plugins.icons")
require("plugins.indent")
require("plugins.harpoon")
require("plugins.gitSigns")
require("plugins.status")
require("plugins.copilot")
require("plugins.diffView")
require("plugins.format")
require("plugins.lint")
require("plugins.inlineMarkdown")

vim.api.nvim_create_autocmd("Signal", {
	pattern = "SIGUSR1",
	callback = function()
		package.loaded["nvim-theme-matugen"] = nil
		require("nvim-theme-matugen")
		package.loaded["plugins.status"] = nil
		require("plugins.status")
	end,
})
