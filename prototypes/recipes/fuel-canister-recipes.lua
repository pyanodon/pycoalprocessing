local skipped_fluids = {
    hydrogen = true,
    ["pressured-hydrogen"] = true,
}

RECIPE{
    type = "recipe",
    name = "empty-jerry-can",
    categories = {"crafting"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "steel-plate", amount = 1},
        {type = "item", name = "plastic-bar", amount = 2},
    },
    results = {
        {type = "item", name = "empty-fuel-canister", amount = 1},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/jerry-can.png",
    icon_size = 64,
    subgroup = "py-cans",
    order = "fuel-canister",
}:add_unlock("plastics")

for f, fluid in pairs(data.raw.fluid) do
    if fluid.fuel_value and not skipped_fluids[fluid.name] and fluid.auto_barrel ~= false then
        local fluid_icon = table.deepcopy(fluid.icons) or {{icon = fluid.icon}} --[[@as data.IconData[] ]]
        -- Apply to each layer
        for _, icon in pairs(fluid_icon) do
            icon.icon_size = icon.icon_size or fluid.icon_size or 64
            icon.scale = 16 / icon.icon_size -- 32 = 0.5, 64 = 0.25
        end

        local recipe_icon = {
            {icon = "__pycoalprocessinggraphics__/graphics/empty.png",                icon_size = 32},
            {icon = "__pycoalprocessinggraphics__/graphics/icons/empty-jerrycan.png", icon_size = 64, scale = 0.4, shift = {-6.4, -6.4}},
        }

        local icons = {{icon = "__pycoalprocessinggraphics__/graphics/icons/jerry-can.png", icon_size = 64}}

        local fill_recipe_icon = table.deepcopy(icons);
        
        for _, icon in pairs(fluid_icon) do
            icon.shift = icon.shift or {} --[[@as data.Vector]]
            local x, y = icon.shift[1] or icon.shift.x or 0, icon.shift[2] or icon.shift.y or 0
            icon.shift = {x, y + 2}
            table.insert(icons, icon)
            local icon = table.deepcopy(icon)
            icon.shift = {x + 7.5, y + 7.5}
            table.insert(recipe_icon, icon)
            local icon = table.deepcopy(icon)
            icon.shift = {x - 14, y - 14}
            table.insert(fill_recipe_icon, icon)
        end

        ITEM{
            type = "item",
            name = fluid.name .. "-canister",
            localised_name = {"item-name.fill-can", fluid.localised_name or {"fluid-name." .. fluid.name}},
            icons = icons,
            flags = {},
            subgroup = "py-full-cans",
            order = "canister-[full-" .. fluid.name .. "-canister]",
            fuel_value = "10MJ",
            fuel_categories = {"jerry"},
            burnt_result = "empty-fuel-canister",
            stack_size = 20,
            autotech_ignore = true,
        }

        local fuel_amount = 50
        if string.match(fluid.fuel_value, "[kK]J") then
            fuel_amount = math.ceil(10 / (string.match(fluid.fuel_value, "[%d%.]+") --[[@as int]] / 1000))
        elseif string.match(fluid.fuel_value, "[mM]J") then
            fuel_amount = math.ceil(10 / string.match(fluid.fuel_value, "[%d%.]+") --[[@as int]])
        end

        RECIPE{
            type = "recipe",
            name = "fill-" .. fluid.name .. "-canister",
            localised_name = {"recipe-name.fill-can", fluid.localised_name or {"fluid-name." .. fluid.name}},
            icons = fill_recipe_icon,
            categories = {"crafting-with-fluid"},
            enabled = false,
            energy_required = 0.2,
            ingredients = {
                {type = "fluid", name = fluid.name,            amount = fuel_amount},
                {type = "item",  name = "empty-fuel-canister", amount = 1},
            },
            results = {
                {type = "item", name = fluid.name .. "-canister", amount = 1},
            },
            autotech_ignore = true,
            hide_from_signal_gui = false,
            subgroup = "py-fill-cans",
            order = "canister-[fill-" .. fluid.name .. "-canister]",
        }:add_unlock("plastics")


        RECIPE{
            type = "recipe",
            name = "empty-" .. fluid.name .. "-canister",
            localised_name = {"recipe-name.empty-can", fluid.localised_name or {"fluid-name." .. fluid.name}},
            icons = recipe_icon,
            categories = {"crafting-with-fluid"},
            enabled = false,
            energy_required = 0.2,
            ingredients = {
                {type = "item", name = fluid.name .. "-canister", amount = 1},
            },
            results = {
                {type = "fluid", name = fluid.name,            amount = fuel_amount},
                {type = "item",  name = "empty-fuel-canister", amount = 1},
            },
            autotech_ignore = true,
            unlock_results = false,
            main_product = fluid.name,
            hide_from_signal_gui = false,
            subgroup = "py-empty-cans",
            order = "canister-[empty-" .. fluid.name .. "-canister]",
        }:add_unlock("plastics")
    end
end
