-- sketchybar's `display` is its own arrangement id, which neither
-- aerospace nor NSScreen order follows. These translate.
local displays = {}

-- aerospace's %{monitor-id} counts left to right, by x then y.
local function by_position()
  local all = sbar.query("displays") or {}
  table.sort(all, function(a, b)
    if a.frame.x ~= b.frame.x then
      return a.frame.x < b.frame.x
    end
    return a.frame.y < b.frame.y
  end)
  return all
end

-- aerospace monitor-id to sketchybar display, for every display.
function displays.from_aerospace()
  local map = {}
  for i, d in ipairs(by_position()) do
    map[i] = d["arrangement-id"]
  end
  return map
end

-- A CGDirectDisplayID to sketchybar display.
function displays.from_cg(id)
  for _, d in ipairs(sbar.query("displays") or {}) do
    if d.DirectDisplayID == id then
      return d["arrangement-id"]
    end
  end
end

-- The sketchybar display aerospace has focused, passed to `fn`.
function displays.focused(fn)
  sbar.exec("aerospace list-monitors --focused --format '%{monitor-id}'", function(out)
    fn(displays.from_aerospace()[tonumber(out)])
  end)
end

return displays
