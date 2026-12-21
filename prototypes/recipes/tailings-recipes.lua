local tailings_copper_iron =
    RECIPE{
        type = "recipe",
        name = "tailings-copper-iron",
        localised_name = {"recipe-name.tailings-ore-extraction", {"item-name.copper-ore"}, {"item-name.iron-ore"}, {"fluid-name.tar"}},
        categories = {"quenching-tower"},
        enabled = false,
        energy_required = 2,
        ingredients = {
            {type = "fluid", name = "tar",   amount = 500},
            {type = "fluid", name = "water", amount = 500},
        },
        results = {
            {type = "fluid", name = "tailings",     amount = 500},
            {type = "fluid", name = "flue-gas",     amount = 150},
            {type = "fluid", name = "water-saline", amount = 250},
            {type = "item",  name = "iron-ore",     amount = 1,  independent_probability = 0.4},
            {type = "item",  name = "copper-ore",   amount = 1,  independent_probability = 0.4},
        },
        icons = {
            {icon = "__pycoalprocessinggraphics__/graphics/icons/dirty-water.png",      icon_size = 64},
            {icon = "__pycoalprocessinggraphics__/graphics/icons/ores/copper-iron.png", icon_size = 32},
        },
        icon_size = 64,
        subgroup = "py-quenching-ores",
        order = "tailings-a",
    }:add_unlock("separation")

local tailings_borax_niobium = tailings_copper_iron:copy("tailings-borax-niobium"):extend():add_unlock("fluid-separation"):replace_result("copper-ore", "raw-borax"):replace_result("iron-ore", "niobium-ore")
tailings_borax_niobium.localised_name = {"recipe-name.tailings-ore-extraction", {"item-name.raw-borax"}, {"item-name.niobium-ore"}, {"fluid-name.tar"}}
tailings_borax_niobium.icons --[[@cast -?]][2].icon = "__pycoalprocessinggraphics__/graphics/icons/ores/borax-niobium.png"
