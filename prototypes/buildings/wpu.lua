RECIPE{
    type = "recipe",
    name = "wpu-mk01",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "wood",                amount = 20},
        {type = "item", name = "iron-plate",          amount = 20},
        {type = "item", name = "steam-engine",        amount = 1},
        {type = "item", name = "iron-gear-wheel",     amount = 15},
        {type = "item", name = "burner-mining-drill", amount = 2},
        {type = "item", name = "copper-cable",        amount = 50},
    },
    results = {
        {type = "item", name = "wpu-mk01", amount = 1},
    },
}:add_unlock("wood-processing")

for i = 1, 4 do
    if not mods.pyrawores and i == 2 then return end

    local name = "wpu-mk0" .. i
    local icon = "__pycoalprocessinggraphics__/graphics/icons/" .. name .. ".png"
    local icon_size = 64

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-cp-buildings-mk0" .. i,
        order = "c",
        place_result = name,
        stack_size = 10,
    }

    ENTITY{
        type = "assembling-machine",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 1, result = name},
        fast_replaceable_group = "wpu",
        max_health = 800 * i,
        vector_to_place_result = {-0.5, 3.3},
        corpse = "medium-remnants",
        dying_explosion = "medium-explosion",
        collision_box = {{-2.8, -2.8}, {2.8, 2.8}},
        selection_box = {{-3.0, -3.0}, {3.0, 3.0}},
        module_slots = i,
        allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
        crafting_categories = {"wpu"},
        crafting_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {
                pollution = 1,
            },
        },
        energy_usage = (500 * i) .. "kW",
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/wpu/left.png",
                        width = 96,
                        height = 277,
                        line_length = 21,
                        frame_count = 130,
                        shift = {-1.5, -1.328},
                        animation_speed = 0.42,
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/wpu/right.png",
                        width = 96,
                        height = 277,
                        line_length = 21,
                        frame_count = 130,
                        shift = {1.5, -1.328},
                        animation_speed = 0.42,
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/wpu/left-mask.png",
                        width = 96,
                        height = 277,
                        line_length = 21,
                        frame_count = 130,
                        shift = {-1.5, -1.328},
                        animation_speed = 0.42,
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/wpu/right-mask.png",
                        width = 96,
                        height = 277,
                        line_length = 21,
                        frame_count = 130,
                        shift = {1.5, -1.328},
                        animation_speed = 0.42,
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                },
            },
        },
        impact_category = "metal",
        working_sound = {
            sound = {filename = "__pycoalprocessinggraphics__/sounds/wpu.ogg", volume = 1.0},
        },
        circuit_connector = circuit_connector_definitions["wpu"],
        circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
    }

    -- https://github.com/pyanodon/pycoalprocessing/commit/cf03a35fa5dec4c74a464d847b4e266394317726
    if not mods["pystellarexpedition"] then
        local legacy = table.deepcopy(data.raw["assembling-machine"][name])
        legacy.vector_to_place_result = nil
        legacy.name = name .. "-legacy"
        legacy.hidden = true
        legacy.localised_name = {"", {"entity-name." .. name}, " (Legacy)"}
        data:extend{legacy}
    end
end

RECIPE{
    type = "recipe",
    name = "wpu-mk02",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "wpu-mk01",         amount = 1},
        {type = "item", name = "engine-unit",      amount = 2},
        {type = "item", name = "advanced-circuit", amount = 25},
        {type = "item", name = "plastic-bar",      amount = 50},
        {type = "item", name = "nexelit-plate",    amount = 15},
        {type = "item", name = "fast-inserter",    amount = 4},
        {type = "item", name = "duralumin",        amount = 10},
    },
    results = {
        {type = "item", name = "wpu-mk02", amount = 1},
    },
}

RECIPE{
    type = "recipe",
    name = "wpu-mk03",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "wpu-mk02",             amount = 1},
        {type = "item", name = "bulk-inserter",        amount = 4},
        {type = "item", name = "electric-engine-unit", amount = 4},
        {type = "item", name = "niobium-plate",        amount = 25},
        {type = "item", name = "processing-unit",      amount = 10},
        {type = "item", name = "titanium-plate",       amount = 10},
        {type = "item", name = "stainless-steel",      amount = 10},
        {type = "item", name = "nbti-alloy",           amount = 10},
        {type = "item", name = "nmf-mk01",             amount = 1},
    },
    results = {
        {type = "item", name = "wpu-mk03", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("wpu-mk03"):add_ingredient_unsafe{type = "item", name = "phosphate-glass", amount = 50}:add_ingredient_unsafe{type = "item", name = "biopolymer", amount = 35}:add_ingredient_unsafe{type = "item", name = "aerogel", amount = 15}
end

RECIPE{
    type = "recipe",
    name = "wpu-mk04",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "wpu-mk03",              amount = 1},
        {type = "item", name = "low-density-structure", amount = 10},
        {type = "item", name = "nbfe-alloy",            amount = 10},
        {type = "item", name = "tin-plate",             amount = 20},
        {type = "item", name = "super-steel",           amount = 30},
        {type = "item", name = "super-alloy",           amount = 10},
        {type = "item", name = "boron-carbide",         amount = 10},
        {type = "item", name = "science-coating",       amount = 1},
        {type = "item", name = "control-unit",          amount = 3},
    },
    results = {
        {type = "item", name = "wpu-mk04", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("wpu-mk04"):replace_ingredient_unsafe("control-unit", "intelligent-unit"):add_ingredient_unsafe{type = "item", name = "superconductor-servomechanims", amount = 5}:add_ingredient_unsafe{type = "item", name = "hyperelastic-material", amount = 4}
end
