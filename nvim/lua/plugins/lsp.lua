-- LSP
vim.lsp.enable({
  "nixd",
  "lua_ls",
  "bashls",
  "jsonls",
  "yamlls",
  "pyright",
  "ts_ls",
  "clangd",
  "tombi",
})

-- Advertise nvim-cmp completion capabilities (snippets etc.) to all servers
vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- Inlay hints: show parameter names/types inline, e.g. (direction: LEFT)
vim.lsp.inlay_hint.enable(true)

-- Servers that need explicit settings to send hints
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      hint = {
        enable = true,
        paramName = "All", -- show hints at call sites: paramName = value
        paramType = true, -- show types in function definitions
      },
    },
  },
})

vim.lsp.config("ts_ls", {
  settings = {
    typescript = {
      inlayHints = {
        includeInlayParameterNameHints = "all",
        includeInlayParameterNameHintsWhenArgumentMatchesName = true,
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
    javascript = {
      inlayHints = {
        includeInlayParameterNameHints = "all",
        includeInlayParameterNameHintsWhenArgumentMatchesName = true,
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
  },
})

vim.lsp.config("pyright", {
  settings = {
    python = {
      analysis = {
        inlayHints = {
          callArgumentNames = true,
          functionReturnTypes = true,
          variableTypes = true,
        },
      },
    },
  },
})

-- LSP keymaps
vim.keymap.set("n", "<leader>lh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

-- Diagnostics
--vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
--vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })