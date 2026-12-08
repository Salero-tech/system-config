-- Icons (web-devicons plugin + custom folders)
require("iconTheme").setup()

-- folder icons
xplr.config.node_types.directory = {
  meta  = { icon = "" },
  -- style = { fg = "Cyan" },
}

-- folder git
xplr.config.node_types.special[".git"] = {
  meta  = { icon = "" },
  style = { fg = "DarkGray" },
}

-- folder direnv
xplr.config.node_types.special[".direnv"] = {
  meta  = { icon = "" },
  style = { fg = "DarkGray" },
}

-- folder github
xplr.config.node_types.special[".github"] = {
  meta  = { icon = "" },
  style = { fg = "Cyan" },
}
