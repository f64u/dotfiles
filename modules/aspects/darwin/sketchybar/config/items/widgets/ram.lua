local icons = require("icons")
local colors = require("colors")
local widgets = require("helpers.widgets")

-- helpers/event_providers/ram_load fires "ram_update" every 2 seconds.
sbar.exec("killall ram_load >/dev/null 2>&1; $CONFIG_DIR/helpers/bin/ram_load ram_update 2.0")

-- Used share of memory, coloured by the kernel's pressure level
-- (1 normal, 2 warning, 4 critical) rather than by the number itself.
local level_colors = { ["1"] = colors.green, ["2"] = colors.orange, ["4"] = colors.red }

local ram = widgets.graph("widgets.ram", { icon = icons.ram, color = colors.green, label = "??%" })

local function human(bytes)
  for _, unit in ipairs({ "", "k", "M", "G" }) do
    if bytes < 1000 or unit == "G" then
      return string.format(bytes < 10 and unit ~= "" and "%.1f%s" or "%.0f%s", bytes, unit)
    end
    bytes = bytes / 1000
  end
end

-- While pages move, the module becomes a swap readout: the chip turns
-- orange/red and the value becomes a rate. The graph keeps showing usage.
ram:subscribe("ram_update", function(env)
  local used = tonumber(env.used_percent)
  local rate = tonumber(env.swap_rate) or 0
  ram:push({ used / 100. })

  local alarm = rate >= 10e6 and colors.red or colors.orange
  local swapping = rate > 0
  ram:set({
    graph = { color = level_colors[env.pressure_level] or colors.green },
    icon = {
      color = swapping and alarm or colors.white,
    },
    label = {
      string = swapping and (human(rate) .. "/s") or (used .. "%"),
      color = swapping and alarm or colors.white,
    },
  })
end)

ram:subscribe("mouse.clicked", function()
  sbar.exec("open -a 'Activity Monitor'")
end)
