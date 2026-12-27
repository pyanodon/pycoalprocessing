---Make empty canister in assembly machine.
RECIPE{
    type = "recipe",
    name = "empty-gas-canister",
    categories = {"crafting"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "steel-plate",  amount = 2}, --bob aluminium-plate
        {type = "item", name = "copper-plate", amount = 1}, --bob brass-plate
    },
    results = {
        {type = "item", name = "empty-gas-canister", amount = 1},
    },
    icons = {{
        icon = "__pycoalprocessinggraphics__/graphics/icons/canister.png",
        icon_size = 32,
        tint = {r = 0.5, g = 0.5, b = 0.5},
    }},
}:add_unlock("methanol-processing-1")

ITEM{
    type = "item",
    name = "empty-gas-canister",
    icons = {{
        icon = "__pycoalprocessinggraphics__/graphics/icons/canister.png",
        icon_size = 32,
        tint = {r = 0.5, g = 0.5, b = 0.5},
    }},
    flags = {},
    subgroup = "py-cans",
    order = "gas-canister-a-[gas-canister]",
    stack_size = 20,
}

RECIPE{
    type = "recipe",
    name = "fill-methanol-gas-canister",
    localised_name = {"recipe-name.fill-methanol-gas-canister"},
    categories = {"crafting-with-fluid"}, --bob bob-pump
    enabled = false,
    hide_from_signal_gui = false,
    energy_required = 0.2,
    ingredients = {
        {type = "fluid", name = "methanol",           amount = 100},
        {type = "item",  name = "empty-gas-canister", amount = 1},
    },
    results = {
        {type = "item", name = "methanol-gas-canister", amount = 1},
    },
    icons = {
        {
            icon = "__pycoalprocessinggraphics__/graphics/icons/canister.png",
            icon_size = 32
        },
        {
            icon = "__pycoalprocessinggraphics__/graphics/icons/methanol.png",
            icon_size = 32,
            scale = 0.5,
            shift = {-8, -8}
        },
    },
    subgroup = "py-cans",
    order = "gas-canister-c-[fill-gas-canister]",
}:add_unlock("methanol-processing-1")

-- empty canister
--duplicate recipe for use directly in rectisol
RECIPE{
    type = "recipe",
    name = "empty-methanol-gas-canister",
    categories = {"crafting-with-fluid"},
    enabled = false,
    hide_from_signal_gui = false,
    energy_required = 0.2,
    ingredients = {
        {type = "item", name = "methanol-gas-canister", amount = 1},
    },
    results = {
        {type = "item",  name = "empty-gas-canister", amount = 1},
        {type = "fluid", name = "methanol",           amount = 100},
    },
    icons = {
        {
            icon = "__pycoalprocessinggraphics__/graphics/icons/canister.png",
            icon_size = 32,
            tint = {r = 0.5, g = 0.5, b = 0.5}
        },
        {
            icon = "__pycoalprocessinggraphics__/graphics/icons/methanol.png",
            icon_size = 32,
            scale = 0.5,
            shift = {8, 8},
            tint = {r = 0.5, g = 0.5, b = 0.5}
        },
    },
    subgroup = "py-cans",
    order = "gas-canister-d-[empty-methanol-gas-canister]",
}:add_unlock("methanol-processing-1")

ITEM{
    type = "item",
    name = "methanol-gas-canister",
    icon = "__pycoalprocessinggraphics__/graphics/icons/canister.png",
    icon_size = 32,
    flags = {},
    subgroup = "py-cans",
    order = "gas-canister-b-[methanol-gas-canister]",
    stack_size = 20,
}
