-- Based on the Space Age "foundation" tile, re-pointed at this mod's graphics.
local tile = table.deepcopy(data.raw.tile["foundation"])

local vanilla_path = "__space-age__/graphics/terrain/foundation/"
local mod_path = "__razi-protocol-early-foundation__/graphics/terrain/"

local function repoint_graphics(t)
  for key, value in pairs(t) do
    if type(value) == "table" then
      repoint_graphics(value)
    elseif type(value) == "string" and value:sub(1, #vanilla_path) == vanilla_path then
      t[key] = mod_path .. value:sub(#vanilla_path + 1)
    end
  end
end

repoint_graphics(tile.variants)

tile.name = "rpef-foundation"
tile.order = "a[artificial]-f[rpef-foundation]"
tile.layer = 10
tile.minable = {mining_time = 0.5, result = "rpef-foundation"}
tile.placeable_by = nil
tile.map_color = {70, 52, 38}

tile.walking_speed_modifier = 0.8
tile.vehicle_friction_modifier = 1.5

data:extend({tile})
