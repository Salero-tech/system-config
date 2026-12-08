-- Linting
local lint = require("lint")

lint.linters_by_ft = {
  -- Python
  python = { "ruff" },

  -- Nix
  nix = { "statix", "deadnix" },

  -- JavaScript / TypeScript
  javascript = { "eslint" },
  javascriptreact = { "eslint" },
  typescript = { "eslint" },
  typescriptreact = { "eslint" },

  -- Shell
  bash = { "shellcheck" },
  sh = { "shellcheck" },

  -- C / C++
  c = { "clangtidy" },
  cpp = { "clangtidy" },

  -- YAML
  yaml = { "yamllint" },

  -- Rust
  rust = { "clippy" },

  -- Go
  go = { "golangcilint" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
  callback = function()
    -- ignore_errors: don't nag about linters that aren't installed (e.g. clippy, golangcilint)
    lint.try_lint(nil, { ignore_errors = true })
  end,
})

vim.keymap.set("n", "<leader>ll", function()
  lint.try_lint()
end, {
  desc = "Lint file",
})