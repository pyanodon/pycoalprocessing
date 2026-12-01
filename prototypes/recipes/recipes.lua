RECIPE {
    type = "recipe",
    name = "iron-oxide-smelting",
    enabled = true,
    categories = {"smelting"},
    energy_required = 3.5,
    ingredients = {{type = "item", name = "iron-oxide", amount = 20}},
    results = {
        {type = "item", name = "iron-plate", amount = 10}
    }
}

RECIPE {
    type = "recipe",
    name = "soil",
    categories = {"soil-extraction"},
    enabled = true,
    energy_required = 8,
    ingredients = {
        {type = "fluid", name = "water", amount = 800}
    },
    results = {
        {type = "item", name = "soil", amount = 16}
    }
}

RECIPE {
    type = "recipe",
    name = "fawogae",
    categories = {"fawogae"},
    enabled = true,
    --hidden = true,
    energy_required = 5.0,
    ingredients = {
        {type = "fluid", name = "water", amount = 900}
    },
    results = {
        {type = "item", name = "fawogae", amount = 8}
    }
}

RECIPE {
    type = "recipe",
    name = "soil-washing",
    categories = {"washer"},
    enabled = true,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "soil",  amount = 30},
        {type = "fluid", name = "water", amount = 600}
    },
    results = {
        {type = "item",  name = "sand",         amount = 10},
        {type = "fluid", name = "muddy-sludge", amount = 100}
    },
    main_product = "sand",
    icon = "__pycoalprocessinggraphics__/graphics/icons/soil-washer.png",
    icon_size = 32,
    subgroup = "py-washer",
    order = "c"
}

RECIPE {
    type = "recipe",
    name = "muddy-sludge",
    categories = {"washer"},
    enabled = true,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "soil",  amount = 10},
        {type = "fluid", name = "water", amount = 100}
    },
    results = {
        {type = "fluid", name = "muddy-sludge", amount = 100}
    },
    -- main_product = "sand",
    subgroup = "py-washer",
    order = "a",
}

RECIPE {
    type = "recipe",
    name = "sand-washing",
    categories = {"washer"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "sand",  amount = 10},
        {type = "fluid", name = "water", amount = 200}
    },
    results = {
        {type = "item",  name = "pure-sand",    amount = 8},
        {type = "fluid", name = "muddy-sludge", amount = 80}
    },
    main_product = "pure-sand",
    icon = "__pycoalprocessinggraphics__/graphics/icons/sand-washer.png",
    icon_size = 32,
    subgroup = "py-washer",
    order = "a"
}:add_unlock("filtration")

RECIPE {
    type = "recipe",
    name = "fawogae-substrate",
    categories = {"crafting"},
    enabled = true,
    energy_required = 3.5,
    ingredients = {
        {type = "item", name = "fawogae", amount = 10},
        {type = "item", name = "coke",    amount = 5}
    },
    results = {
        {type = "item", name = "fawogae-substrate", amount = 10}
    },
    main_product = "fawogae-substrate",
    icon = "__pycoalprocessinggraphics__/graphics/icons/fawogae-substrate.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "f"
}

RECIPE {
    type = "recipe",
    name = "flask",
    enabled = true,
    categories = {"glassworks"},
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "molten-glass", amount = 25, fluidbox_index = 2},
        {type = "item",  name = "wood",         amount = 10}
    },
    results = {
        {type = "item", name = "flask", amount = 2}
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/mip/glassware-01.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "f"
}

if mods.pyrawores then
    RECIPE("flask"):remove_ingredient("molten-glass"):add_ingredient_unsafe {type = "fluid", name = "molten-glass", amount = 200, fluidbox_index = 2}
end

RECIPE {
    type = "recipe",
    name = "automation-science-pack",
    enabled = true,
    energy_required = 8,
    ingredients = {
        {type = "item", name = "fawogae-substrate", amount = 20},
        {type = "item", name = "flask",             amount = 4}
    },
    results = {
        {type = "item", name = "automation-science-pack", amount = 6}
    }
}

RECIPE {
    type = "recipe",
    name = "cooling-water",
    categories = {"cooling"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "steam", amount = 400, minimum_temperature = 100}
    },
    results = {
        {type = "fluid", name = "water", amount = 400, temperature = 100}
    },
    main_product = "water",
    subgroup = "py-fluids",
    order = "a",
    icon = "__pycoalprocessinggraphics__/graphics/icons/cooling-water.png",
    icon_size = 32
}:add_unlock("cooling-tower-1")

RECIPE {
    type = "recipe",
    name = "cooling-water-2",
    categories = {"cooling"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "steam", amount = 400, minimum_temperature = 200}
    },
    results = {
        {type = "fluid", name = "water", amount = 400, temperature = 200}
    },
    main_product = "water",
    subgroup = "py-fluids",
    order = "a",
    icon = "__pycoalprocessinggraphics__/graphics/icons/cooling-water.png",
    icon_size = 32
}:add_unlock("cooling-tower-2")

RECIPE {
    type = "recipe",
    name = "fluegas-to-syngas",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 7,
    ingredients = {
        {type = "fluid", name = "flue-gas",      amount = 3000},
        {type = "item",  name = "active-carbon", amount = 1}
    },
    results = {
        {type = "fluid", name = "syngas", amount = 300}
    },
    subgroup = "py-syngas",
    order = "a",
    icon = "__pycoalprocessinggraphics__/graphics/icons/fluegas_to_syngas.png",
    icon_size = 32
}:add_unlock("filtration")

RECIPE {
    type = "recipe",
    name = "chemical-science-pack",
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "optical-fiber",    amount = 10},
        {type = "item", name = "advanced-circuit", amount = 2},
        {type = "item", name = "copper-cable",     amount = 16},
        {type = "item", name = "iron-plate",       amount = 20},
        {type = "item", name = "nexelit-plate",    amount = 20}
    },
    results = {
        {type = "item", name = "chemical-science-pack", amount = 6}
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/science-pack-3.png",
    icon_size = 64,
}

RECIPE {
    type = "recipe",
    name = "bone-solvent",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "olefin",   amount = 100},
        {type = "item",  name = "bonemeal", amount = 10}
    },
    results = {
        {type = "fluid", name = "organic-solvent", amount = 50}
    },
    main_product = "organic-solvent",
    icon = "__pycoalprocessinggraphics__/graphics/icons/bone-solvent.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "e"
}:add_unlock("organic-solvent")

RECIPE {
    type = "recipe",
    name = "dirty-acid",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item",  name = "biofilm",  amount = 1},
        {type = "fluid", name = "tailings", amount = 200}
    },
    results = {
        {type = "fluid", name = "acidgas", amount = 60}
    },
    main_product = "acidgas",
    icon = "__pycoalprocessinggraphics__/graphics/icons/acidgas.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "f"
}:add_unlock("biofilm")

RECIPE {
    type = "recipe",
    name = "olefin-filtration",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "zinc-chloride", amount = 5},
        {type = "fluid", name = "olefin",        amount = 400}
    },
    results = {
        {type = "fluid", name = "methanol", amount = 200}
    },
    main_product = "methanol",
    icon = "__pycoalprocessinggraphics__/graphics/icons/methanol.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "h"
}:add_unlock("fuel-production")

RECIPE {
    type = "recipe",
    name = "oleochemicals-crude-oil",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 5.0,
    ingredients = {
        {type = "item",  name = "filtration-media", amount = 1},
        {type = "fluid", name = "oleochemicals",    amount = 300}
    },
    results = {
        {type = "fluid", name = "crude-oil", amount = 400}
    },
    main_product = "crude-oil",
    icon = "__pycoalprocessinggraphics__/graphics/icons/oleochemicals-crude-oil.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "h"
}:add_unlock("advanced-oil-processing")

RECIPE {
    type = "recipe",
    name = "crushed-iron",
    categories = {"smelting"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {{type = "item", name = "crushed-iron", amount = 1}},
    results = {
        {type = "item", name = "iron-plate", amount = 2}
    },
}:add_unlock("advanced-material-processing")

RECIPE {
    type = "recipe",
    name = "crushed-copper",
    categories = {"smelting"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {{type = "item", name = "crushed-copper", amount = 1}},
    results = {
        {type = "item", name = "copper-plate", amount = 2}
    },
}:add_unlock("advanced-material-processing")

RECIPE {
    type = "recipe",
    name = "aromatics-to-rubber",
    categories = {"methanol"},
    enabled = false,
    energy_required = 1.5,
    ingredients = {
        {type = "fluid", name = "aromatics", amount = 60},
        {type = "fluid", name = "syngas",    amount = 40}
    },
    results = {
        {type = "fluid", name = "crude-oil", amount = 70}
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/aromatics-rubber.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "w"
}:add_unlock("advanced-oil-processing")

RECIPE {
    type = "recipe",
    name = "aromatics-to-plastic",
    categories = {"oil-processing"},
    enabled = false,
    energy_required = 1.5,
    ingredients = {
        {type = "fluid", name = "aromatics", amount = 40},
        {type = "fluid", name = "syngas",    amount = 60}
    },
    results = {
        {type = "item", name = "plastic-bar", amount = 1}
    },
    main_product = "plastic-bar",
    icon = "__pycoalprocessinggraphics__/graphics/icons/aromatics-rubber.png",
    icon_size = 32,
}:add_unlock("plastics")

RECIPE {
    type = "recipe",
    name = "nas-battery",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "sulfur",      amount = 20},
        {type = "item", name = "copper-ore",  amount = 60},
        {type = "item", name = "steel-plate", amount = 1},
        {type = "item", name = "chromium",    amount = 1}
    },
    results = {
        {type = "item", name = "battery", amount = 6}
    },
}:add_unlock("battery")

if mods.pyrawores then
    RECIPE("nas-battery"):replace_ingredient_unsafe("copper-ore", "sodium-hydroxide"):add_ingredient_unsafe {type = "item", name = "lead-plate", amount = 6}
end

if mods.pyhightech then
    RECIPE("nas-battery"):add_ingredient_unsafe {type = "item", name = "rayon", amount = 2}
end

RECIPE {
    type = "recipe",
    name = "fluegas-filtration",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "fluid", name = "flue-gas", amount = 100}
    },
    results = {
        {type = "item", name = "ash", amount = 2}
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/ash.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "g"
}:add_unlock("filtration")

RECIPE {
    type = "recipe",
    name = "lime",
    categories = {"hpf"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "coke",      amount = 15},
        {type = "item", name = "limestone", amount = 10}
    },
    results = {
        {type = "item",  name = "lime",           amount = 10},
        {type = "fluid", name = "carbon-dioxide", amount = 100, autotech_is_not_primary_source = true}
    },
    main_product = "lime"
}:add_unlock("separation")

RECIPE {
    type = "recipe",
    name = "fuelrod-mk01",
    categories = {"hpf"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {
        {type = "item", name = "niobium-plate", amount = 2},
        {type = "item", name = "nexelit-ore",   amount = 10},
        {type = "item", name = "coke",          amount = 10}
    },
    results = {
        {type = "item", name = "fuelrod-mk01", amount = 3}
    }
}:add_unlock("advanced-material-processing-2")

RECIPE {
    type = "recipe",
    name = "glass-core",
    categories = {"glassworks"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {
        {type = "fluid", name = "molten-glass", amount = 10, fluidbox_index = 2},
        {type = "item",  name = "steel-plate",  amount = 3},
        {type = "item",  name = "sulfur",       amount = 4}
    },
    results = {
        {type = "item", name = "glass-core", amount = 1}
    },
    main_product = "glass-core"
}:add_unlock("fine-electronics")

if mods.pyrawores then
    RECIPE("glass-core"):remove_ingredient("molten-glass"):add_ingredient_unsafe {type = "fluid", name = "molten-glass", amount = 100, fluidbox_index = 2}
    RECIPE("glass-core"):replace_ingredient_unsafe("steel-plate", "silver-plate")
end

RECIPE {
    type = "recipe",
    name = "cladding",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 2.0,
    ingredients = {
        {type = "fluid", name = "molten-glass",    amount = 20},
        {type = "fluid", name = "niobium-complex", amount = 60}
    },
    results = {
        {type = "item", name = "cladding", amount = 1}
    },
    main_product = "cladding"
}:add_unlock("fine-electronics")

if mods.pyrawores then
    RECIPE("cladding"):remove_ingredient("molten-glass"):add_ingredient_unsafe {type = "item", name = "glass", amount = 5}
end

if mods.pyhightech then
    RECIPE("cladding"):add_ingredient_unsafe {type = "fluid", name = "nitrobenzene", amount = 50}
end

RECIPE {
    type = "recipe",
    name = "ppd",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "water",     amount = 500},
        {type = "fluid", name = "aromatics", amount = 50}
    },
    results = {
        {type = "item", name = "ppd", amount = 10}
    },
    main_product = "ppd"
}:add_unlock("kevlar")

if mods.pyrawores then
    RECIPE("ppd"):replace_ingredient_unsafe("water", {type = "fluid", name = "hydrogen", amount = 500}):add_ingredient_unsafe {type = "fluid", name = "chlorine", amount = 400}.categories = {"electrolyzer"}
end

if mods.pyhightech then
    RECIPE("ppd"):replace_ingredient_unsafe("aromatics", {type = "fluid", name = "nitrobenzene", amount = 50})
end

RECIPE {
    type = "recipe",
    name = "kevlar",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 6.0,
    ingredients = {
        {type = "item",  name = "ppd",             amount = 5},
        {type = "fluid", name = "tpa",             amount = 50},
        {type = "fluid", name = "organic-solvent", amount = 100}
    },
    results = {
        {type = "item", name = "kevlar", amount = 5}
    },
    main_product = "kevlar"
}:add_unlock("kevlar")

if mods.pyhightech then
    RECIPE("kevlar"):add_ingredient_unsafe {type = "item", name = "nylon", amount = 5}
end

RECIPE {
    type = "recipe",
    name = "kevlar-coating",
    categories = {"crafting"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item", name = "copper-coating", amount = 1},
        {type = "item", name = "kevlar",         amount = 1}
    },
    results = {
        {type = "item", name = "kevlar-coating", amount = 1}
    },
    main_product = "kevlar-coating"
}:add_unlock("fine-electronics")

RECIPE {
    type = "recipe",
    name = "nbfe-alloy",
    categories = {"hpf"}, --bobs smelting
    enabled = false,
    energy_required = 4.0,
    ingredients = {
        {type = "item", name = "iron-plate",    amount = 15},
        {type = "item", name = "niobium-plate", amount = 4}
    },
    results = {
        {type = "item", name = "nbfe-alloy", amount = 2}
    },
    main_product = "nbfe-alloy"
}:add_unlock("niobium")

if mods.pyrawores then
    RECIPE("nbfe-alloy"):replace_category("hpf", "py-rawores-smelter")
end

RECIPE {
    type = "recipe",
    name = "nbfe-coating",
    categories = {"crafting"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item", name = "kevlar-coating", amount = 1},
        {type = "item", name = "nbfe-alloy",     amount = 1}
    },
    results = {
        {type = "item", name = "nbfe-coating", amount = 1}
    },
    main_product = "nbfe-coating"
}:add_unlock("fine-electronics")

RECIPE {
    type = "recipe",
    name = "cladded-core",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 2.0,
    ingredients = {
        {type = "item", name = "cladding",   amount = 1},
        {type = "item", name = "glass-core", amount = 1}
    },
    results = {
        {type = "item", name = "cladded-core", amount = 1}
    },
    main_product = "cladded-core"
}:add_unlock("fine-electronics")

if mods.pyrawores then
    RECIPE("cladded-core"):add_ingredient_unsafe {type = "item", name = "aramid", amount = 1}
end

RECIPE {
    type = "recipe",
    name = "copper-coating",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item",  name = "copper-plate",    amount = 10},
        {type = "item",  name = "cladded-core",    amount = 1},
        {type = "fluid", name = "organic-solvent", amount = 20}
    },
    results = {
        {type = "item", name = "copper-coating", amount = 2}
    },
    main_product = "copper-coating"
}:add_unlock("fine-electronics")

if mods.pyrawores then
    RECIPE("copper-coating").categories = {"electrolyzer"}
    RECIPE("copper-coating"):replace_ingredient_unsafe("organic-solvent", {type = "fluid", name = "water-saline", amount = 100})
end

RECIPE {
    type = "recipe",
    name = "optical-fiber",
    categories = {"advanced-crafting"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item", name = "plastic-bar",  amount = 8},
        {type = "item", name = "nbfe-coating", amount = 1}
    },
    results = {
        {type = "item", name = "optical-fiber", amount = 3}
    },
    main_product = "optical-fiber"
}:add_unlock("fine-electronics")

if mods.pyrawores then
    RECIPE("optical-fiber"):remove_ingredient("plastic-bar"):add_ingredient {type = "item", name = "plastic-bar", amount = 5}
end

RECIPE {
    type = "recipe",
    name = "biofilm",
    categories = {"crafting"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item", name = "fawogae-substrate", amount = 20},
        {type = "item", name = "lime",              amount = 5},
        {type = "item", name = "organics",          amount = 5}
    },
    results = {
        {type = "item", name = "biofilm", amount = 6}
    },
    main_product = "biofilm"
}:add_unlock("biofilm")

if mods.pyhightech then
    RECIPE("biofilm"):add_ingredient_unsafe {type = "item", name = "rayon", amount = 2}
end

RECIPE {
    type = "recipe",
    name = "filtration-media",
    categories = {"crafting"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "item", name = "pure-sand",     amount = 30},
        {type = "item", name = "active-carbon", amount = 3},
        {type = "item", name = "gravel",        amount = 25}
    },
    results = {
        {type = "item", name = "filtration-media", amount = 5}
    },
    main_product = "filtration-media",
}:add_unlock("advanced-oil-processing")

if mods.pyrawores then
    RECIPE("filtration-media"):add_ingredient_unsafe {type = "item", name = "glass", amount = 6}
end

RECIPE {
    type = "recipe",
    name = "nexelit-ore-1",
    categories = {"evaporator"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "tailings", amount = 500}
    },
    results = {
        {type = "item", name = "nexelit-ore",   amount = 1},
        {type = "item", name = "tailings-dust", amount = 1, independent_probability = 0.4}
    },
    main_product = "nexelit-ore",
    subgroup = "py-mill",
}:add_unlock("nexelit")

RECIPE {
    type = "recipe",
    name = "sulfuric-acid",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "fluid", name = "hydrogen-peroxide", amount = 50},
        {type = "item",  name = "sulfur",            amount = 5},
    },
    results = {
        {type = "fluid", name = "sulfuric-acid", amount = 50}
    },
    main_product = "sulfuric-acid",
}

RECIPE {
    type = "recipe",
    name = "powdered-quartz",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "crushed-quartz", amount = 5}
    },
    results = {
        {type = "item", name = "powdered-quartz", amount = 5},
        {type = "item", name = "gravel",          amount = 1, independent_probability = 0.5}
    },
    main_product = "powdered-quartz",
    subgroup = "py-items",
}:add_unlock("advanced-material-processing")

RECIPE {
    type = "recipe",
    name = "small-electric-pole-2",
    categories = {"crafting"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "treated-wood", amount = 3},
        {type = "item", name = "copper-cable", amount = 3},
    },
    results = {
        {type = "item", name = "small-electric-pole", amount = 3}
    },
    allow_as_intermediate = false
}:add_unlock("creosote")

RECIPE {
    type = "recipe",
    name = "gun-powder",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item",  name = "sulfur",       amount = 1},
        {type = "item",  name = "coke",         amount = 3},
        {type = "fluid", name = "water-saline", amount = 100},
    },
    results = {
        {type = "item", name = "gunpowder", amount = 5}
    }
}:add_unlock("military")

RECIPE {
    type = "recipe",
    name = "firearm-magazine",
    categories = {"crafting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "steel-plate",  amount = 1},
        {type = "item", name = "gunpowder",    amount = 10},
        {type = "item", name = "copper-plate", amount = 1},
    },
    results = {
        {type = "item", name = "firearm-magazine", amount = 5}
    }
}:add_unlock("military")
