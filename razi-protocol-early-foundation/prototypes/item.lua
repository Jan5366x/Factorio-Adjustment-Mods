data:extend(
{
    {
        type = "item",
        name = "rpef-foundation",
        icon = "__razi-protocol-early-foundation__/graphics/icons/foundation.png",
        subgroup = "terrain",
        order = "c[foundation]-g[rpef-foundation]",
        inventory_move_sound = item_sounds.metal_large_inventory_move,
        pick_sound = item_sounds.metal_large_inventory_pickup,
        drop_sound = item_sounds.metal_large_inventory_move,
        stack_size = 10,
        default_import_location = "gleba",
        weight = 100*kg,
        place_as_tile =
        {
          result = "rpef-foundation",
          condition_size = 1,
          condition = {layers={}},
          tile_condition =
          {
            "lava", "lava-hot", -- only lava
          }
        }
      }
}


)
