-- Settings
vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.showmode = false

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.cindent = false
vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"

vim.o.exrc = true;

-- copy
vim.opt.clipboard = "unnamedplus"
vim.keymap.set("n", "d", '"_d')
vim.keymap.set("n", "D", '"_D')
vim.keymap.set("x", "d", '"_d')
vim.keymap.set("x", "D", '"_D')

-- Whitespace
vim.opt.list = true
vim.opt.listchars = {
  space = "·",
  tab = "→ ",
  trail = "•",
}



local sock = vim.env.NVIM_SOCK
if sock and sock ~= "" and vim.v.servername ~= sock then
  pcall(vim.fn.serverstart, sock)
end
