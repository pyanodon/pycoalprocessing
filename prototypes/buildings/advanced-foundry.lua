RECIPE{
    type = "recipe",
    name = "advanced-foundry-mk01",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "copper-cable",  amount = 30},
        {type = "item", name = "iron-plate",    amount = 30},
        {type = "item", name = "stone-furnace", amount = 10},
        {type = "item", name = "stone-brick",   amount = 20},
    },
    results = {
        {type = "item", name = "advanced-foundry-mk01", amount = 1},
    },
}:add_unlock("steel-processing")

if mods.pyrawores then
    RECIPE("advanced-foundry-mk01"):replace_ingredient_unsafe("steel-furnace", {type = "item", name = "py-burner", amount = 1})
end

for i = 1, 4 do
    if not mods.pyrawores and i == 2 then return end

    local name = "advanced-foundry-mk0" .. i
    local icon = "__pycoalprocessinggraphics__/graphics/icons/" .. name .. ".png"
    local icon_size = 64

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-cp-buildings-mk0" .. i,
        order = "b",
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
        fast_replaceable_group = "advanced-foundry",
        max_health = 600 * i,
        corpse = "medium-remnants",
        dying_explosion = "medium-explosion",
        collision_box = {{-2.9, -2.9}, {2.9, 2.9}},
        selection_box = {{-3.0, -3.0}, {3.0, 3.0}},
        use_mirroring = true,
        module_slots = i,
        allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
        crafting_categories = {"advanced-foundry", "smelting"},
        crafting_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {
                pollution = 1,
            },
        },
        energy_usage = (1.2 * i) .. "MW",
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/advanced-foundry/advanced-foundry-base.png",
                        width = 224,
                        height = 224,
                        line_length = 9,
                        frame_count = 76,
                        shift = {0.3, -0.5},
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/advanced-foundry/advanced-foundry-base-mask.png",
                        width = 224,
                        height = 224,
                        line_length = 9,
                        frame_count = 76,
                        shift = {0.3, -0.5},
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                        tint = py.tints[i],
                    },
                    {
                        filename = "__pycoalprocessinggraphics__/graphics/entity/advanced-foundry/advanced-foundry-top.png",
                        width = 224,
                        height = 41,
                        line_length = 9,
                        frame_count = 76,
                        shift = {0.3, -4.63},
                        animation_speed = 0.5,
                        allow_reducing_frames = true,
                    },
                },
            },
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = py.sexy_pipe_pictures(),
                pipe_picture_frozen = py.sexy_pipe_pictures_frozen(),
                pipe_covers = pipecoverspictures(),
                secondary_draw_orders = {north = -1, east = -1, west = -1},
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {2.5, -0.5}, direction = defines.direction.east}},
            },
            {
                production_type = "input",
                pipe_picture = py.sexy_pipe_pictures(),
                pipe_picture_frozen = py.sexy_pipe_pictures_frozen(),
                pipe_covers = pipecoverspictures(),
                secondary_draw_orders = {north = -1, east = -1, west = -1},
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0.5, 2.5}, direction = defines.direction.south}},
            },
            {
                production_type = "output",
                pipe_picture = py.sexy_pipe_pictures(),
                pipe_picture_frozen = py.sexy_pipe_pictures_frozen(),
                pipe_covers = pipecoverspictures(),
                secondary_draw_orders = {north = -1, east = -1, west = -1},
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-2.5, -0.5}, direction = defines.direction.west}},
            },
            {
                production_type = "output",
                pipe_picture = py.sexy_pipe_pictures(),
                pipe_picture_frozen = py.sexy_pipe_pictures_frozen(),
                pipe_covers = pipecoverspictures(),
                secondary_draw_orders = {north = -1, east = -1, west = -1},
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-0.5, 2.5}, direction = defines.direction.south}},
            },
        },
        impact_category = "metal",
        working_sound = {
            sound = {filename = "__pycoalprocessinggraphics__/sounds/advanced-foundry.ogg", volume = 0.45},
        },
        circuit_connector = circuit_connector_definitions["adv-foundry"],
        circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
    }
end

RECIPE{
    type = "recipe",
    name = "advanced-foundry-mk02",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "advanced-foundry-mk01", amount = 1},
        {type = "item", name = "nexelit-plate",         amount = 20},
        {type = "item", name = "concrete",              amount = 60},
        {type = "item", name = "engine-unit",           amount = 4},
        {type = "item", name = "steel-plate",           amount = 40},
        {type = "item", name = "plastic-bar",           amount = 10},
        {type = "item", name = "advanced-circuit",      amount = 10},
        {type = "item", name = "duralumin",             amount = 30},
        {type = "item", name = "stainless-steel",       amount = 15},
        {type = "item", name = "glass",                 amount = 15},
    },
    results = {
        {type = "item", name = "advanced-foundry-mk02", amount = 1},
    },
}

RECIPE{
    type = "recipe",
    name = "advanced-foundry-mk03",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "advanced-foundry-mk02", amount = 1},
        {type = "item", name = "concrete",              amount = 100},
        {type = "item", name = "processing-unit",       amount = 15},
        {type = "item", name = "niobium-plate",         amount = 10},
        {type = "item", name = "electric-engine-unit",  amount = 4},
        {type = "item", name = "titanium-plate",        amount = 10},
        {type = "item", name = "super-steel",           amount = 20},
        {type = "item", name = "nbti-alloy",            amount = 20},
        {type = "item", name = "py-heat-exchanger",     amount = 1},
    },
    results = {
        {type = "item", name = "advanced-foundry-mk03", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("advanced-foundry-mk03"):add_ingredient_unsafe{type = "item", name = "paramagnetic-material", amount = 20}:add_ingredient_unsafe{type = "item", name = "harmonic-absorber", amount = 15}
end

RECIPE{
    type = "recipe",
    name = "advanced-foundry-mk04",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "advanced-foundry-mk03", amount = 1},
        {type = "item", name = "low-density-structure", amount = 20},
        {type = "item", name = "nbfe-alloy",            amount = 10},
        {type = "item", name = "lead-plate",            amount = 40},
        {type = "item", name = "super-alloy",           amount = 30},
        {type = "item", name = "wall-shield",           amount = 5},
        {type = "item", name = "science-coating",       amount = 2},
        {type = "item", name = "control-unit",          amount = 5},
    },
    results = {
        {type = "item", name = "advanced-foundry-mk04", amount = 1},
    },
}

if mods.pyhightech then
    RECIPE("advanced-foundry-mk04"):replace_ingredient_unsafe("control-unit", "intelligent-unit"):add_ingredient_unsafe{type = "item", name = "superconductor-servomechanims", amount = 6}:add_ingredient_unsafe{type = "item", name = "pi-josephson-junction", amount = 4}
end
