RECIPE{
    type = "recipe",
    name = "anthraquinone",
    categories = {"rectisol"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "aromatics", amount = 100},
        {type = "fluid", name = "steam",     amount = 600},
        {type = "item",  name = "chromium",  amount = 2},
    },
    results = {
        {type = "fluid", name = "anthraquinone", amount = 50},
    },
}:add_unlock("sulfur-processing")

if mods.pyrawores then
    RECIPE("anthraquinone"):remove_ingredient("steam"):add_ingredient_unsafe{type = "fluid", name = "liquid-nitrogen", amount = 10}
end

FLUID{
    type = "fluid",
    name = "anthraquinone",
    icon = "__pycoalprocessinggraphics__/graphics/icons/anthraquinone.png",
    icon_size = 32,
    default_temperature = 10,
    base_color = {r = 0.737, g = 0.592, b = 0.917},
    flow_color = {r = 1, g = 1, b = 1},
    max_temperature = 100,
    gas_temperature = 15,
    subgroup = "py-syngas",
    order = "z-[anthraquinone]",
}
