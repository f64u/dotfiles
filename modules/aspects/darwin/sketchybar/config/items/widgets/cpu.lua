local icons = require("icons")
local colors = require("colors")
local widgets = require("helpers.widgets")

-- cpu_load fires "cpu_update" every 2 seconds.
sbar.exec("killall cpu_load >/dev/null 2>&1; $CONFIG_DIR/helpers/bin/cpu_load cpu_update 2.0")

local cpu = widgets.graph("widgets.cpu", { icon = icons.cpu, color = colors.blue, label = "??%" })

cpu:subscribe("cpu_update", function(env)
  -- Also available: env.user_load, env.sys_load
  local load = tonumber(env.total_load)
  cpu:push({ load / 100. })

  -- Orange/red mean "look", as on ram and disk.
  local color = (load >= 90 and colors.red) or (load >= 70 and colors.orange) or colors.blue

  cpu:set({
    graph = { color = color },
    label = env.total_load .. "%",
  })
end)

cpu:subscribe("mouse.clicked", function(env)
  sbar.exec("open -a 'Activity Monitor'")
end)
