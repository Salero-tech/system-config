-- Layouts
-- default layouts for reference: https://github.com/sayanarijit/xplr/blob/main/src/init.lua
local custom = xplr.config.layouts.custom

-- Filter bar, tree, logs + selection below
local tree_body = {
  Vertical = {
    config = {
      constraints = {
        { Length = 3 },
        { Min = 1 },
        { Length = 10 },
      },
    },
    splits = {
      "SortAndFilter",
      custom.tree_view_fullscreen,
      {
        Horizontal = {
          config = {
            constraints = {
              { Percentage = 50 },
              { Percentage = 50 },
            },
          },
          splits = {
            "InputAndLogs",
            "Selection",
          },
        },
      },
    },
  },
}

custom.treeNoHelp = tree_body

custom.treeWithHelp = {
  Horizontal = {
    config = {
      constraints = {
        { Percentage = 70 },
        { Percentage = 30 },
      },
    },
    splits = {
      tree_body,
      "HelpMenu",
    },
  },
}

-- Minimal: filter bar + file table
custom.pick = {
  Vertical = {
    config = {
      constraints = {
        { Length = 2 },
        { Min = 1 },
      },
    },
    splits = {
      "SortAndFilter",
      "Table",
    },
  },
}

-- Add to the built-in "switch layout" mode (ctrl-w) instead of replacing it
local function switch_to(kind, name, help)
  return {
    help = help,
    messages = {
      { [kind] = name },
      "PopMode",
    },
  }
end

local on_key = xplr.config.modes.builtin.switch_layout.key_bindings.on_key
on_key["t"] = switch_to("SwitchLayoutCustom", "treeWithHelp", "tree with help menu")
on_key["T"] = switch_to("SwitchLayoutCustom", "treeNoHelp", "tree without help menu")
on_key["n"] = switch_to("SwitchLayoutBuiltin", "default", "normal with help menu")
on_key["N"] = switch_to("SwitchLayoutBuiltin", "no_help", "normal without help menu")
on_key["P"] = switch_to("SwitchLayoutCustom", "pick", "picker without help menu")
