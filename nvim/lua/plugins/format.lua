-- Formatting
require("conform").setup({
  formatters_by_ft = {
    -- Python
    python = { "ruff_format", "black" },

    -- Nix
    nix = { "alejandra" },

    -- Lua
    lua = { "stylua" },

    -- JavaScript / TypeScript
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },

    -- Web
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    less = { "prettier" },
    vue = { "prettier" },
    svelte = { "prettier" },
    astro = { "prettier" },

    -- Data
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    toml = { "taplo" },

    -- Shell
    bash = { "shfmt" },
    sh = { "shfmt" },
    zsh = { "shfmt" },
    fish = { "fish_indent" },

    -- Markdown
    markdown = { "prettier" },
    ["markdown.mdx"] = { "prettier" },

    -- C / C++
    c = { "clang_format" },
    cpp = { "clang_format" },
    objc = { "clang_format" },
    objcpp = { "clang_format" },

    -- Rust
    rust = { "rustfmt" },

    -- Go
    go = { "gofmt", "goimports" },

    -- Java
    java = { "google-java-format" },

    -- Kotlin
    kotlin = { "ktlint" },

    -- Ruby
    ruby = { "rubocop" },

    -- PHP
    php = { "php_cs_fixer" },

    -- SQL
    sql = { "sql_formatter" },

    -- GraphQL
    graphql = { "prettier" },

    -- Terraform
    terraform = { "terraform_fmt" },
    ["terraform-vars"] = { "terraform_fmt" },

    -- Docker
    dockerfile = { "prettier" },

    -- XML
    xml = { "xmlformatter" },

    -- Protobuf
    proto = { "buf" },
  },

  default_format_opts = {
    lsp_format = "fallback",
  },
})

vim.keymap.set("n", "<leader>lf", function()
  require("conform").format({
    async = true,
    lsp_format = "fallback",
  })
end, {
  desc = "Format file",
})
