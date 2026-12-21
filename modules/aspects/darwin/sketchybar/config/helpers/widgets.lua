-- Shapes that more than one item uses.
local colors = require("colors")
local settings = require("settings")

local widgets = { graph_width = 42 }

-- A small plot on the right with its value above it (cpu, ram, disk).
function widgets.graph(name, opts)
  return sbar.add("graph", name, widgets.graph_width, {
    position = "right",
    graph = { color = opts.color },
    background = {
      height = 22,
      color = { alpha = 0 },
      border_color = { alpha = 0 },
      drawing = true,
    },
    icon = { string = opts.icon },
    label = {
      string = opts.label,
      font = {
        family = settings.font.numbers,
        style = "Bold",
        size = 9.0,
      },
      align = "right",
      padding_right = 0,
      width = 0,
      y_offset = 4,
    },
    padding_right = settings.paddings + 6,
    update_freq = opts.update_freq,
  })
end

-- An outer border round an item that has its own: a single-item bracket.
function widgets.double_border(item)
  sbar.add("bracket", { item.name }, {
    background = {
      color = colors.transparent,
      height = 30,
      border_color = colors.grey,
    },
  })
end

return widgets
