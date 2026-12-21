local icons = require("icons")
local colors = require("colors")
local widgets = require("helpers.widgets")

-- Same shape as cpu and ram, but a level rather than a trend: the plot is
-- filled to how full the data volume is, labelled with what's free.
local disk = widgets.graph("widgets.disk", {
  icon = icons.disk,
  color = colors.lavender,
  label = "???G",
  update_freq = 300,
})

disk:subscribe({ "forced", "routine", "system_woke" }, function()
  sbar.exec("df -H /System/Volumes/Data | awk 'NR==2 {print $4, $5}'", function(out)
    local free, used = out:match("(%S+)%s+(%d+)%%")
    used = tonumber(used)
    if not used then
      return
    end

    -- Refill every column so the level is flat from the first sample.
    local samples = {}
    for i = 1, widgets.graph_width do
      samples[i] = used / 100.
    end
    disk:push(samples)
    disk:set({
      graph = {
        color = (used >= 95 and colors.red) or (used >= 85 and colors.orange) or colors.lavender,
      },
      label = free,
    })
  end)
end)

disk:subscribe("mouse.clicked", function()
  sbar.exec("open -a 'Disk Utility'")
end)
