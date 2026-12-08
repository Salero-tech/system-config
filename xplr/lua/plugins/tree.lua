-- Tree view (t in default mode toggles it)
local tree_view = require("tree-view")
local default_render = tree_view.render_node

-- kitty draws nerd-font icons big (2 cells) only if the next cell holds a
-- space. xplr never writes the blank cell after an icon on first draw, so
-- icons start small. An en-space (U+2002) also counts and is always written.
local EN_SPACE = "\226\128\130"

tree_view.setup({
  mode = "default",
  key = "t",
  render_node = function(node)
    local r = default_render(node)
    local icon = node.meta and node.meta.icon
    if icon and r:sub(1, #icon + 1) == icon .. " " then
      r = icon .. EN_SPACE .. r:sub(#icon + 2)
    end
    return r
  end,
})
