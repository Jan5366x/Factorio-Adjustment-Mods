data:extend(
{
    {
        type = "recipe",
        name = "rpef-foundation",
        categories = {"organic"}, -- biochamber
        -- Gleba only
        surface_conditions =
        {
          {property = "pressure",        min = 2000, max = 2000},
          {property = "magnetic-field",  min = 25,   max = 25},
          {property = "gravity",         min = 20,   max = 20},
          {property = "solar-power",     min = 50,   max = 50},
          {property = "day-night-cycle", min = 10 * 60 * 60, max = 10 * 60 * 60}
        },
        enabled = false,
        ingredients =
        {
          {type = "item", name = "tungsten-carbide", amount = 70},
          {type = "item", name = "steel-plate", amount = 50},
          {type = "item", name = "tungsten-plate", amount = 50},
          {type = "item", name = "refined-concrete", amount = 70},
          {type = "item", name = "carbon-fiber", amount = 50},
          {type = "item", name = "bioflux", amount = 20},
          {type = "fluid", name = "lubricant", amount = 20}
        },
        energy_required = 10,
        results = {{type = "item", name = "rpef-foundation", amount = 1}}
    },
})
