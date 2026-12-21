local pipes = {
    north = {
        filename = "__pycoalprocessinggraphics__/graphics/entity/carbon-filter/top.png",
        priority = "low",
        width = 44,
        height = 25,
    },
}

RECIPE{
    type = "recipe",
    name = "carbon-filter",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "assembling-machine-2", amount = 1},
        {type = "item", name = "pipe",                 amount = 2},
        {type = "item", name = "steam-engine",         amount = 3},
        {type = "item", name = "iron-plate",           amount = 20},
        {type = "item", name = "iron-gear-wheel",      amount = 30},
    },
    results = {
        {type = "item", name = "carbon-filter", amount = 1},
    },
}:add_unlock("filtration")

for i = 1, 4 do
    if not mods.pyrawores and i == 2 then return end

    local name = i == 1 and "carbon-filter" or "carbon-filter-mk0" .. i
    local icon = "__pycoalprocessinggraphics__/graphics/icons/" .. name .. ".png"
    local icon_size = 64

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-cp-buildings-mk0" .. i,
        order = "e",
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
        fast_replaceable_group = "carbon-filter",
        max_health = 150 * i,
        corpse = "big-remnants",
        dying_explosion = "medium-explosion",
        collision_box = {{-2.25, -2.25}, {2.25, 2.25}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        use_mirroring = true,
        module_slots = i,
        allowed_effects = {"consumption", "speed", "pollution", "productivity"},
        crafting_categories = {"carbonfilter"},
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
                        filename = "__pycoalprocessinggraphics__/graphics/entity/carbon-filter/carbon-filter.png",
                        priority = "high",
                        width = 171,
                        height = 167,
                        frame_count = 25,
                        line_length = 5,
                        shift = {0.1, -0.125},
                        animation_speed = 1.5,
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/carbon-filter/carbon-filter-mask.png",
                        priority = "high",
                        width = 171,
                        height = 167,
                        frame_count = 25,
                        line_length = 5,
                        shift = {0.1, -0.125},
                        animation_speed = 1.5,
                        tint = py.tints[i],
                    },
                },
            },
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", {0, 0.36}, {0, -0.95}, nil, nil, pipes),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {2.0, 0.0}, direction = defines.direction.east}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", {0, 0.36}, {0, -0.95}, nil, nil, pipes),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0.0, 2.0}, direction = defines.direction.south}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", {0, 0.36}, {0, -0.95}, nil, nil, pipes),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-2.0, 0.0}, direction = defines.direction.west}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", {0, 0.36}, {0, -0.95}, nil, nil, pipes),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {0.0, -2.0}, direction = defines.direction.north}},
            },
        },
        impact_category = "metal",
        working_sound = {
            sound = {filename = "__pycoalprocessinggraphics__/sounds/carbon-filter.ogg"},
            idle_sound = {filename = "__pycoalprocessinggraphics__/sounds/carbon-filter.ogg", volume = 0.3},
        },
        circuit_connector = circuit_connector_definitions["carbon-filter"],
        circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
    }
end

RECIPE{
    type = "recipe",
    name = "carbon-filter-mk02",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "carbon-filter",    amount = 1},
        {type = "item", name = "engine-unit",      amount = 2},
        {type = "item", name = "plastic-bar",      amount = 10},
        {type = "item", name = "nexelit-plate",    amount = 15},
        {type = "item", name = "advanced-circuit", amount = 5},
        {type = "item", name = "duralumin",        amount = 20},
    },
    results = {
        {type = "item", name = "carbon-filter-mk02", amount = 1},
    },
}

RECIPE{
    type = "recipe",
    name = "carbon-filter-mk03",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "carbon-filter-mk02",   amount = 1},
        {type = "item", name = "processing-unit",      amount = 5},
        {type = "item", name = "niobium-plate",        amount = 20},
        {type = "item", name = "niobium-pipe",         amount = 10},
        {type = "item", name = "electric-engine-unit", amount = 1},
        {type = "item", name = "kevlar",               amount = 10},
        {type = "item", name = "titanium-plate",       amount = 30},
        {type = "item", name = "stainless-steel",      amount = 15},
        {type = "item", name = "nbti-alloy",           amount = 15},
    },
    results = {
        {type = "item", name = "carbon-filter-mk03", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("carbon-filter-mk03"):add_ingredient_unsafe{type = "item", name = "re-magnet", amount = 30}:add_ingredient_unsafe{type = "item", name = "superconductor", amount = 20}:add_ingredient_unsafe{type = "item", name = "paramagnetic-material", amount = 15}
end

RECIPE{
    type = "recipe",
    name = "carbon-filter-mk04",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "carbon-filter-mk03",    amount = 1},
        {type = "item", name = "low-density-structure", amount = 15},
        {type = "item", name = "nbfe-alloy",            amount = 5},
        {type = "item", name = "tin-plate",             amount = 30},
        {type = "item", name = "super-steel",           amount = 20},
        {type = "item", name = "super-alloy",           amount = 10},
        {type = "item", name = "wall-shield",           amount = 4},
        {type = "item", name = "science-coating",       amount = 1},
        {type = "item", name = "control-unit",          amount = 3},
    },
    results = {
        {type = "item", name = "carbon-filter-mk04", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("carbon-filter-mk04"):replace_ingredient_unsafe("control-unit", "intelligent-unit"):add_ingredient_unsafe{type = "item", name = "superconductor-servomechanims", amount = 5}:add_ingredient_unsafe{type = "item", name = "quantum-vortex-storage-system", amount = 2}
end
