data:extend(
{
  {
      type = "technology",
        name = "rpef-foundation",
        icon = "__razi-protocol-early-foundation__/graphics/technology/foundation.png",
        icon_size = 256,
        effects =
        {
          {
            type = "unlock-recipe",
            recipe = "rpef-foundation",
          }
        },
        prerequisites =
        {
          "production-science-pack",
          "utility-science-pack",
          "metallurgic-science-pack",
          "carbon-fiber"
        },
        unit =
        {
          count = 10000,
          ingredients =
          {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1},
            {"production-science-pack", 1},
            {"utility-science-pack", 1},
            {"space-science-pack", 1},
            {"metallurgic-science-pack", 1},
            {"agricultural-science-pack", 1}
          },
          time = 60
        }
  },
})