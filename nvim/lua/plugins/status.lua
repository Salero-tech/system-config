-- Icons by character code, so copy/paste can't break them
local function icon(code)
  return vim.fn.nr2char(code) .. " "
end

local icons = {
  formatter = icon(0xf0ad), -- wrench
  linter = icon(0xf00c),    -- check
  lsp = icon(0xf085),       -- cogs
  added = icon(0xf067),     -- plus
  modified = icon(0xf040),  -- pencil
  removed = icon(0xf068),   -- minus
  error = icon(0xf057),     -- circle with x
  warn = icon(0xf071),      -- warning triangle
  info = icon(0xf05a),      -- info circle
  hint = icon(0xf0eb),      -- light bulb
}

-- Build a lualine theme from the matugen base16 palette
local function get_theme()
  local ok, b16 = pcall(require, "base16-colorscheme")
  local c = ok and b16.colors
  if not c or not c.base00 then
    return "auto"
  end

  local function mode(color)
    return {
      a = { fg = c.base00, bg = color, gui = "bold" },
      b = { fg = c.base05, bg = c.base02 },
      c = { fg = c.base04, bg = c.base01 },
    }
  end

  return {
    normal = mode(c.base0D),
    insert = mode(c.base0B),
    visual = mode(c.base0E),
    replace = mode(c.base08),
    command = mode(c.base09),
    inactive = mode(c.base03),
  }
end

local function formatter_status()
  local ok, conform = pcall(require, "conform")
  if not ok then
    return ""
  end

  local names = {}
  for _, formatter in ipairs(conform.list_formatters(0)) do
    table.insert(names, formatter.name)
  end

  if #names == 0 then
    return ""
  end
  return icons.formatter .. table.concat(names, ", ")
end

local function linter_status()
  local ok, lint = pcall(require, "lint")
  if not ok then
    return ""
  end

  local linters = lint.linters_by_ft[vim.bo.filetype]
  if not linters or vim.tbl_isempty(linters) then
    return ""
  end
  return icons.linter .. table.concat(linters, ", ")
end

require("lualine").setup({
  options = {
    theme = get_theme(),
    globalstatus = true,
    section_separators = "",
    component_separators = "",
  },

  sections = {
    lualine_a = {
      {
        "mode",
        fmt = function(s)
          return s:sub(1, 1)
        end,
      },
    },

    lualine_b = {
      { "branch" },
      {
        "diff",
        symbols = {
          added = icons.added,
          modified = icons.modified,
          removed = icons.removed,
        },
      },
    },

    lualine_c = {
      { "filename", path = 1 },
      {
        "diagnostics",
        symbols = {
          error = icons.error,
          warn = icons.warn,
          info = icons.info,
          hint = icons.hint,
        },
      },
    },

    lualine_x = {
      { formatter_status },
      { linter_status },
      { "lsp_status", icon = vim.fn.nr2char(0xf085) },
      { "filetype" },
      {
        "encoding",
        cond = function()
          local enc = vim.bo.fileencoding
          return enc ~= "" and enc ~= "utf-8"
        end,
      },
      {
        "fileformat",
        cond = function()
          return vim.bo.fileformat ~= "unix"
        end,
      },
    },

    lualine_y = {},

    lualine_z = {
      { "location" },
    },
  },
})
