--(( Coal Processing 1))--
RECIPE{
    type = "recipe",
    name = "bonemeal",
    categories = {"ulric"},
    enabled = false,
    energy_required = 45,
    ingredients = {
        {type = "item", name = "ralesia",             amount = 10},
        {type = "item", name = "muddy-sludge-barrel", amount = 5},
    },
    results = {
        {type = "item", name = "bonemeal", amount = 5},
        {type = "item", name = "barrel",   amount = 5},
    },
    main_product = "bonemeal",
    icon = "__pycoalprocessinggraphics__/graphics/icons/bonemeal.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "g",
}:add_unlock("ulric")

--unused borax recipe
--[[
RECIPE {
    type = "recipe",
    name = "raw-borax",
    categories = {"borax"},
    enabled = false,
    energy_required = 4.5,
    ingredients = {
        {type = "fluid", name = "syngas", amount = 150}
    },
    results = {
        {type = "item", name = "raw-borax", amount = 5}
    },
    main_product = "raw-borax",
    icon = "__pycoalprocessinggraphics__/graphics/icons/raw-borax.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "h"
}:add_unlock("coal-processing-1")
]]
--

RECIPE{
    type = "recipe",
    name = "ralesia",
    categories = {"ralesia"},
    enabled = false,
    energy_required = 7.7,
    ingredients = {
        {type = "fluid", name = "water", amount = 300}, --bob hydrogen
        {type = "item",  name = "soil",  amount = 35},
    },
    results = {
        {type = "item", name = "ralesia", amount = 10},
    },
    main_product = "ralesia",
    icon = "__pycoalprocessinggraphics__/graphics/icons/ralesia.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "h",
}:add_unlock("ralesia")

if mods.pyrawores then
    RECIPE("ralesia"):replace_ingredient_unsafe("water", {type = "fluid", name = "hydrogen", amount = 300})
end

RECIPE{
    type = "recipe",
    name = "rich-clay",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "item",  name = "ash",   amount = 25},
        {type = "fluid", name = "water", amount = 500},
    },
    results = {
        {type = "item", name = "rich-clay", amount = 10},
    },
    main_product = "rich-clay",
    icon = "__pycoalprocessinggraphics__/graphics/icons/rich-clay.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "j",
}:add_unlock("logistic-science-pack")

RECIPE{
    type = "recipe",
    name = "ground-sample01",
    categories = {"crafting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "rich-clay", amount = 5},
        {type = "item", name = "soil",      amount = 10},
    },
    results = {
        {type = "item", name = "ground-sample01", amount = 10},
    },
    main_product = "ground-sample01",
    icon = "__pycoalprocessinggraphics__/graphics/icons/ground-sample01.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "k",
}:add_unlock("logistic-science-pack")

RECIPE{
    type = "recipe",
    name = "bio-sample01",
    categories = {"crafting"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "item", name = "ralesia-seeds", amount = 18},
        {type = "item", name = "bonemeal",      amount = 10},
    },
    results = {
        {type = "item", name = "bio-sample01", amount = 4},
    },
    main_product = "bio-sample01",
    icon = "__pycoalprocessinggraphics__/graphics/icons/bio-sample01.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "l",
}:add_unlock("logistic-science-pack")

RECIPE{
    type = "recipe",
    name = "alien-sample01",
    categories = {"crafting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "bio-sample01",    amount = 4},
        {type = "item", name = "ground-sample01", amount = 15},
    },
    results = {
        {type = "item", name = "alien-sample01", amount = 4},
    },
    main_product = "alien-sample01",
    icon = "__pycoalprocessinggraphics__/graphics/icons/alien-sample01.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "m",
}:add_unlock("logistic-science-pack")

RECIPE{
    type = "recipe",
    name = "equipment-chassi",
    categories = {"crafting"},
    enabled = false,
    energy_required = 7,
    ingredients = {
        {type = "item", name = "iron-plate",         amount = 4},
        {type = "item", name = "copper-plate",       amount = 10},
        {type = "item", name = "electronic-circuit", amount = 1},
    },
    results = {
        {type = "item", name = "equipment-chassi", amount = 2},
    },
    main_product = "equipment-chassi",
    icon = "__pycoalprocessinggraphics__/graphics/icons/equipment-chassi.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "n",
}:add_unlock("lab-instrument")

if mods.pyrawores then
    RECIPE("equipment-chassi"):replace_ingredient_unsafe("copper-plate", "tin-plate")
    RECIPE("equipment-chassi"):replace_ingredient_unsafe("iron-plate", "duralumin")
end

RECIPE{
    type = "recipe",
    name = "lab-instrument",
    categories = {"crafting"},
    enabled = false,
    energy_required = 7,
    ingredients = {
        {type = "item", name = "lens",             amount = 3},
        {type = "item", name = "equipment-chassi", amount = 2},
    },
    results = {
        {type = "item", name = "lab-instrument", amount = 2},
    },
    main_product = "lab-instrument",
    icon = "__pycoalprocessinggraphics__/graphics/icons/mip/lab-05.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "o",
}:add_unlock("lab-instrument")

RECIPE{
    type = "recipe",
    name = "lens",
    categories = {"glassworks"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "molten-glass",   amount = 50, fluidbox_index = 2},
        {type = "item",  name = "boron-trioxide", amount = 1},
    },
    results = {
        {type = "item", name = "lens", amount = 3},
    },
    main_product = "lens",
    icon = "__pycoalprocessinggraphics__/graphics/icons/lens.png",
    icon_size = 32,
    subgroup = "py-items-hpf",
    order = "f",
}:add_unlock("lab-instrument")

if mods.pyrawores then
    RECIPE("lens"):remove_ingredient("molten-glass"):add_ingredient_unsafe{type = "fluid", name = "molten-glass", amount = 100, fluidbox_index = 2}
end

RECIPE{
    type = "recipe",
    name = "boron-trioxide",
    categories = {"hpf"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "boric-acid", amount = 200},
        {type = "item",  name = "coke",       amount = 1},
    },
    results = {
        {type = "item", name = "boron-trioxide", amount = 1},
    },
    main_product = "boron-trioxide",
    icon = "__pycoalprocessinggraphics__/graphics/icons/boron-trioxide.png",
    icon_size = 32,
    subgroup = "py-items-hpf",
    order = "e",
}:add_unlock("lab-instrument")

RECIPE{
    type = "recipe",
    name = "ralesia-seeds",
    categories = {"crafting"},
    enabled = false,
    energy_required = 5.5,
    ingredients = {
        {type = "item", name = "ralesia", amount = 5},
    },
    results = {
        {type = "item", name = "ralesia-seeds", amount = 8},
    },
    main_product = "ralesia-seeds",
    icon = "__pycoalprocessinggraphics__/graphics/icons/ralesia-seeds.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "i",
}:add_unlock("ralesia")

RECIPE{
    type = "recipe",
    name = "logistic-science-pack",
    enabled = false,
    energy_required = 8,
    ingredients = {
        {type = "item", name = "lab-instrument", amount = 2},
        {type = "item", name = "alien-sample01", amount = 4},
    },
    results = {
        {type = "item", name = "logistic-science-pack", amount = 6},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/science-pack-2.png",
    icon_size = 64,
} --:add_unlock("coal-processing-1")

RECIPE{
    type = "recipe",
    name = "borax-washing",
    categories = {"washer"},
    enabled = false,
    energy_required = 7.0,
    ingredients = {
        {type = "fluid", name = "water",     amount = 150},
        {type = "item",  name = "raw-borax", amount = 10},
    },
    results = {
        {type = "item",  name = "borax",        amount = 10},
        {type = "fluid", name = "muddy-sludge", amount = 100},
    },
    main_product = "borax",
    icon = "__pycoalprocessinggraphics__/graphics/icons/borax-washer.png",
    icon_size = 32,
    subgroup = "py-washer",
    order = "d",
}:add_unlock("energy-1")

RECIPE{
    type = "recipe",
    name = "tar-distilation",
    categories = {"distilator"},
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "fluid", name = "tar", amount = 350},
    },
    results = {
        {type = "fluid", name = "flue-gas",       amount = 500},
        {type = "fluid", name = "carbon-dioxide", amount = 100, autotech_is_not_primary_source = not not mods.pyalienlife},
        {type = "fluid", name = "aromatics",      amount = 100},
        {type = "item",  name = "rich-clay",      amount = 1},
    },
    main_product = "carbon-dioxide",
    icon = "__pycoalprocessinggraphics__/graphics/icons/tar-distilation.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "t",
}:add_unlock("tar-processing")

RECIPE{
    type = "recipe",
    name = "tar-gasification",
    categories = {"gasifier"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "fluid", name = "tar",   amount = 250},
        {type = "fluid", name = "water", amount = 600}, --bob liquid-air
    },
    results = {
        {type = "fluid", name = "coal-gas", amount = 200},
        {type = "fluid", name = "flue-gas", amount = 400},
        {type = "item",  name = "ash",      amount = 2},
    },
    main_product = "coal-gas",
    icon = "__pycoalprocessinggraphics__/graphics/icons/tar-gasification.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "j",
}:add_unlock("tar-processing")

if mods.pyrawores then
    RECIPE("tar-gasification"):remove_ingredient("water"):add_ingredient_unsafe{type = "fluid", name = "pressured-air", amount = 50}
end

RECIPE{
    type = "recipe",
    name = "coal-fawogae",
    categories = {"hpf"},
    enabled = false,
    energy_required = 2.0,
    ingredients = {
        {type = "item", name = "fawogae", amount = 10},
    },
    results = {
        {type = "item", name = "coal", amount = 8},
    },
    main_product = "coal",
    icon = "__pycoalprocessinggraphics__/graphics/icons/coal-fawogae.png",
    icon_size = 32,
    subgroup = "py-items-hpf",
    order = "g",
}:add_unlock("coal-processing-1")

if mods.pyrawores then
    RECIPE("coal-fawogae"):replace_result_unsafe("coal", "raw-coal", 3)
end

RECIPE{
    type = "recipe",
    name = "coke-coal",
    categories = {"hpf"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "coal", amount = 10},
    },
    results = {
        {type = "item", name = "coke", amount = 4},
    },
    main_product = "coke",
    icon = "__pycoalprocessinggraphics__/graphics/icons/coke.png",
    icon_size = 32,
    subgroup = "py-items-hpf",
    order = "h",
}:add_unlock("coal-processing-1")

if mods.pyrawores then
    RECIPE("coke-coal"):replace_ingredient_unsafe("coal", "raw-coal", 10)
end

RECIPE{
    type = "recipe",
    name = "stone-distilation",
    categories = {"distilator"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item",  name = "stone", amount = 50},
        {type = "fluid", name = "water", amount = 200},
    },
    results = {
        {type = "item",  name = "tailings-dust", amount = 10},
        {type = "item",  name = "coarse",        amount = 10},
        {type = "fluid", name = "tar",           amount = 100},
        {type = "fluid", name = "tailings",      amount = 100},
    },
    main_product = "tar",
    icon = "__pycoalprocessinggraphics__/graphics/icons/tar.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "z",
}:add_unlock("coal-processing-1")

RECIPE{
    type = "recipe",
    name = "log1",
    categories = {"nursery"},
    enabled = false,
    energy_required = 80,
    ingredients = {},
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c6",
}:add_unlock("wood-processing")

RECIPE{
    type = "recipe",
    name = "log2",
    categories = {"nursery"},
    enabled = false,
    energy_required = 60,
    ingredients = {
        {type = "fluid", name = "water", amount = 500},
    },
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log2.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c7",
}:add_unlock("wood-processing")

RECIPE{
    type = "recipe",
    name = "log3",
    categories = {"nursery"},
    enabled = false,
    energy_required = 40,
    ingredients = {
        {type = "fluid", name = "water", amount = 500},
        {type = "item",  name = "ash",   amount = 30},
    },
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log3.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c8",
}:add_unlock("wood-processing")

RECIPE{
    type = "recipe",
    name = "log-wood",
    categories = {"wpu"},
    enabled = true,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "log", amount = 4},
    },
    results = {
        {type = "item", name = "wood", amount = 20},
    },
    icon = data.raw.item["wood"].icon,
    icon_size = 64,
    subgroup = "py-logs",
    order = "a7",
}:add_unlock("wood-processing")

RECIPE{
    type = "recipe",
    name = "concrete-richclay",
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item",  name = "rich-clay", amount = 15},
        {type = "item",  name = "lime",      amount = 10},
        {type = "fluid", name = "water",     amount = 100},
    },
    results = {
        {type = "item", name = "concrete", amount = 15},
    },
    main_product = "concrete",
    categories = {"hpf"},
    icon = "__base__/graphics/icons/concrete.png",
    icon_size = 64,
    subgroup = "py-items-hpf",
    order = "i",
}:add_unlock("concrete")

RECIPE{
    type = "recipe",
    name = "treated-wood",
    categories = {"tar"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "creosote", amount = 100},
        {type = "item",  name = "wood",     amount = 1},
    },
    results = {
        {type = "item", name = "treated-wood", amount = 2},
    },
    crafting_machine_tint =
    {
        primary = {r = 0.360, g = 0.250, b = 0.070},
        secondary = {r = 1, g = 1, b = 1},
        tertiary = {r = 0.360, g = 0.250, b = 0.070},
        quaternary = {r = 0.360, g = 0.250, b = 0.070},
    },
}:add_unlock("creosote")

--)) Coal Processing 1 ((--

--(( Coal Processing 2))

RECIPE{
    type = "recipe",
    name = "gasify-coal-dust",
    categories = {"gasifier"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "water",     amount = 100},
        {type = "item",  name = "coal-dust", amount = 30},
    },
    results = {
        {type = "fluid", name = "syngas", amount = 70},
        {type = "item",  name = "ash",    amount = 1, independent_probability = 0.3},
    },
    main_product = "syngas",
}:add_unlock("coal-processing-3")

local nichrome = RECIPE{
    type = "recipe",
    name = "nichrome",
    categories = {"hpf"},
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "fluid", name = "water",      amount = 100},
        {type = "item",  name = "iron-plate", amount = 10},
        {type = "item",  name = "chromium",   amount = 8},
    },
    results = {
        {type = "item", name = "nichrome", amount = 1},
    },
}:add_unlock("chromium")

if mods.pyrawores then
    RECIPE("nichrome"):replace_ingredient_unsafe("water", {type = "fluid", name = "nitrogen", amount = 100})
    RECIPE("nichrome"):replace_ingredient_unsafe("iron-plate", "nickel-plate")
end

RECIPE{
    type = "recipe",
    name = "active-carbon",
    categories = {"hpf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "water",         amount = 100},
        {type = "item",  name = "zinc-chloride", amount = 2},
        {type = "item",  name = "coal-dust",     amount = 30},
        --{type="item", name="sodium-hydroxide", amount=5},
    },
    results = {
        {type = "item", name = "active-carbon", amount = 5},
    },
}:add_unlock("filtration")

if mods.pyrawores then
    RECIPE("active-carbon"):remove_ingredient("water"):add_ingredient_unsafe{type = "fluid", name = "nitrogen", amount = 50}:add_ingredient_unsafe{type = "item", name = "sodium-hydroxide", amount = 4}
end

RECIPE{
    type = "recipe",
    name = "zinc-chloride",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "water",        amount = 20}, --bob hydrogen-chloride
        {type = "item",  name = "iron-plate",   amount = 1},  --bob zinc-plate
        {type = "item",  name = "copper-plate", amount = 1},  --bob --remove
    },
    results = {
        {type = "item", name = "zinc-chloride", amount = 1},
        --{type="fluid", name="hydrogen", amount=2}, --bob hydrogen
    },
    main_product = "zinc-chloride",
    icon = "__pycoalprocessinggraphics__/graphics/icons/zinc-chloride.png",
    icon_size = 32,
    order = "d [syn-gas]",
}:add_unlock("filtration")

if mods.pyrawores then
    RECIPE("zinc-chloride"):replace_ingredient_unsafe("iron-plate", "zinc-plate"):replace_ingredient_unsafe("water", {type = "fluid", name = "hydrogen-chloride", amount = 20}):remove_ingredient("copper-plate"):add_result{type = "fluid", name = "hydrogen", amount = 20}
end

RECIPE{
    type = "recipe",
    name = "tailings-dust",
    categories = {"evaporator"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "tailings", amount = 100},
    },
    results = {
        {type = "item",  name = "tailings-dust", amount = 4},
        {type = "fluid", name = "acidgas",       amount = 30, independent_probability = 0.5},
    },
    main_product = "tailings-dust",
    icon = "__pycoalprocessinggraphics__/graphics/icons/tailings_dust.png",
    icon_size = 32,
}:add_unlock("fluid-processing-machines-1")

RECIPE{
    type = "recipe",
    name = "drill-head",
    categories = {"crafting"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "steel-plate", amount = 8},
        {type = "item", name = "chromium",    amount = 3},
        {type = "item", name = "iron-plate",  amount = 5},
    },
    results = {
        {type = "item", name = "drill-head", amount = 3},
    },
}:add_unlock("niobium")

--[[ UNUSED??
RECIPE {
    type = "recipe",
    name = "niobium-ore",
    categories = {"niobium"},
    enabled = false,
    energy_required = 7,
    ingredients = {
        {type = "item", name = "drill-head", amount = 1},
        {type = "fluid", name = "refsyngas", amount = 70}
    },
    results = {
        {type = "item", name = "niobium-ore", amount = 12}
    }
}:add_unlock("placeholder")
]]
--

RECIPE{
    type = "recipe",
    name = "niobium-dust",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "niobium-powder", amount = 5},
    },
    results = {
        {type = "item", name = "niobium-dust", amount = 10},
        {type = "item", name = "gravel",       amount = 2},
    },
    main_product = "niobium-dust",
}:add_unlock("niobium")

RECIPE{
    type = "recipe",
    name = "niobium-concentrate",
    categories = {"classifier"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "niobium-dust", amount = 15},
    },
    results = {
        {type = "item", name = "niobium-concentrate", amount = 10},
        {type = "item", name = "sand",                amount = 2},
    },
    main_product = "niobium-concentrate",
}:add_unlock("niobium")

RECIPE{
    type = "recipe",
    name = "niobium-oxide",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {
        {type = "fluid", name = "water",           amount = 250}, --Added Bob nitrogen-dioxide
        {type = "fluid", name = "niobium-complex", amount = 50},
    },
    results = {
        {type = "item", name = "niobium-oxide", amount = 10},
    },
    main_product = "niobium-oxide",
}:add_unlock("niobium")

if mods.pyrawores then
    RECIPE("niobium-oxide"):replace_ingredient_unsafe("water", {type = "fluid", name = "nitrogen", amount = 250})
end

if mods.pyhightech then
    RECIPE("niobium-oxide"):replace_ingredient_unsafe("water", {type = "fluid", name = "ammonia", amount = 250})
end

RECIPE{
    type = "recipe",
    name = "niobium-plate",
    categories = {"chemistry"}, --bob electrolysis
    enabled = false,
    energy_required = 3.5,
    ingredients = {
        {type = "item", name = "coal",          amount = 20}, --bob salt
        {type = "item", name = "niobium-oxide", amount = 6},
    },
    results = {
        {type = "item", name = "niobium-plate", amount = 4},
    },
    main_product = "niobium-plate",
}:add_unlock("niobium")

if mods.pyrawores then
    RECIPE("niobium-plate"):replace_ingredient_unsafe("coal", "salt").categories = {"electrolyzer"}
end

RECIPE{
    type = "recipe",
    name = "log5",
    categories = {"nursery"},
    enabled = false,
    energy_required = 20,
    ingredients = {
        {type = "fluid", name = "muddy-sludge",   amount = 500},
        {type = "fluid", name = "carbon-dioxide", amount = 300},
    },
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log5.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c9",
}:add_unlock("wood-processing-2")

RECIPE{
    type = "recipe",
    name = "organics-from-wood",
    categories = {"crafting"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "wood", amount = 20},
    },
    results = {
        {type = "item", name = "organics", amount = 20},
    },
    main_product = "organics",
    icon = "__pycoalprocessinggraphics__/graphics/icons/organics.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "v",
}:add_unlock("wood-processing")

RECIPE{
    type = "recipe",
    name = "log4",
    categories = {"nursery"},
    enabled = false,
    energy_required = 30,
    ingredients = {
        {type = "fluid", name = "water",          amount = 500},
        {type = "fluid", name = "carbon-dioxide", amount = 300},
    },
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log4.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c9",
}:add_unlock("wood-processing-2")

RECIPE{
    type = "recipe",
    name = "log6",
    categories = {"nursery"},
    enabled = false,
    energy_required = 15,
    ingredients = {
        {type = "fluid", name = "muddy-sludge",   amount = 500},
        {type = "item",  name = "ash",            amount = 30},
        {type = "fluid", name = "carbon-dioxide", amount = 350},
    },
    results = {
        {type = "item", name = "log", amount = 3},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/log6.png",
    icon_size = 32,
    subgroup = "py-logs",
    order = "c9",
}:add_unlock("wood-processing-2")

RECIPE{
    type = "recipe",
    name = "log-organics",
    categories = {"wpu"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "log", amount = 1},
    },
    results = {
        {type = "item", name = "organics", amount = 50},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/organics.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "a8",
}:add_unlock("wood-processing-2")

RECIPE{
    type = "recipe",
    name = "richdust-separation",
    categories = {"solid-separator"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "rich-dust", amount = 25},
    },
    results = {
        {type = "item", name = "iron-oxide",    amount = 2},
        {type = "item", name = "chromite-sand", amount = 10},
    },
    main_product = "chromite-sand",
    icon = "__pycoalprocessinggraphics__/graphics/icons/richdust-separation.png",
    icon_size = 32,
    subgroup = "py-items-class",
    order = "f",
}:add_unlock("chromium")

if mods.pyrawores then
    RECIPE("richdust-separation"):replace_result_unsafe("chromite-sand", "chromite-sand", 3)
end

RECIPE{
    type = "recipe",
    name = "organic-solvent",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "item",  name = "active-carbon", amount = 5},
        {type = "item",  name = "bonemeal",      amount = 15},
        {type = "fluid", name = "aromatics",     amount = 200},
    },
    results = {
        {type = "fluid", name = "organic-solvent", amount = 400},
    },
    main_product = "organic-solvent",
    icon = "__pycoalprocessinggraphics__/graphics/icons/organic-solvent.png",
    icon_size = 32,
    subgroup = "py-fluids",
    order = "c",
}:add_unlock("filtration-mk02")

RECIPE{
    type = "recipe",
    name = "aromatic-organic",
    categories = {"gasifier"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "fawogae", amount = 20},
        {type = "item", name = "ralesia", amount = 5},
    },
    results = {
        {type = "fluid", name = "aromatics", amount = 200},
    },
    main_product = "aromatics",
    icon = "__pycoalprocessinggraphics__/graphics/icons/aromatics.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "r",
}:add_unlock("sulfur-processing")

RECIPE{
    type = "recipe",
    name = "petgas-methanol",
    categories = {"fluid-separator"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "organic-solvent", amount = 100},
        {type = "fluid", name = "olefin",          amount = 100},
    },
    results = {
        {type = "fluid", name = "petroleum-gas", amount = 100},
        {type = "fluid", name = "methanol",      amount = 100},
    },
    main_product = "methanol",
    icon = "__pycoalprocessinggraphics__/graphics/icons/petgas-methanol.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "c",
}:add_unlock("fluid-separation")

RECIPE{
    type = "recipe",
    name = "oleo-heavy",
    categories = {"fluid-separator"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "oleochemicals", amount = 100},
        {type = "fluid", name = "sulfuric-acid", amount = 200},
    },
    results = {
        {type = "fluid", name = "heavy-oil", amount = 150},
        {type = "fluid", name = "flue-gas",  amount = 500},
        {type = "item",  name = "sulfur",    amount = 5},
    },
    main_product = "heavy-oil",
    icon = "__pycoalprocessinggraphics__/graphics/icons/oleo-heavy.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "d",
}:add_unlock("fluid-separation")

RECIPE{
    type = "recipe",
    name = "making-chromium",
    categories = {"hpf"},
    enabled = false,
    energy_required = 5.5,
    ingredients = {
        {type = "fluid", name = "carbon-dioxide", amount = 150},
        {type = "item",  name = "chromite-sand",  amount = 15},
        {type = "item",  name = "coke",           amount = 5},
        {type = "item",  name = "limestone",      amount = 3},
    },
    results = {
        {type = "item", name = "chromium", amount = 5},
    },
    main_product = "chromium",
    icon = "__pycoalprocessinggraphics__/graphics/icons/chromium.png",
    icon_size = 32,
    subgroup = "py-items-hpf",
    order = "a",
}:add_unlock("chromium")

if mods.pyrawores then
    data.raw.recipe["making-chromium"] = nil
end

RECIPE{
    type = "recipe",
    name = "wood-to-coal",
    localised_name = {"recipe-name.wood-to-coal", {"item-name.wood"}, {"item-name.coal"}},
    localised_description = {"recipe-description.wood-to-coal", {"item-name.wood"}, {"item-name.coal"}},
    icons = {
        {icon = data.raw.item["coal"].icon, icon_size = 64},
        {icon = data.raw.item["wood"].icon, tint = {a = .5}, icon_size = 64},
    },
    icon_size = 64,
    enabled = false,
    categories = {"hpf"},
    subgroup = "py-items-hpf",
    order = "c",
    ingredients = {
        {type = "item", name = "wood", amount = 2},
    },
    results = {
        {type = "item", name = "coal", amount = 1},
    },
    energy_required = 0.5,
} --[[@as data.RecipePrototype]]:add_unlock("coal-processing-3")

RECIPE{
    type = "recipe",
    name = "coal-dust",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 4.0,
    ingredients = {
        {type = "item", name = "coal", amount = 5},
    },
    results = {
        {type = "item", name = "coal-dust", amount = 10},
    },
    main_product = "coal-dust",
    icon = "__pycoalprocessinggraphics__/graphics/icons/coal_dust.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "r",
}:add_unlock("coal-processing-3")

RECIPE{
    type = "recipe",
    name = "sand-brick",
    categories = {"crafting"},
    enabled = false,
    energy_required = 2.0,
    ingredients = {
        {type = "item", name = "sand",      amount = 30},
        {type = "item", name = "rich-clay", amount = 35},
    },
    results = {
        {type = "item", name = "stone-brick", amount = 20},
    },
    main_product = "stone-brick",
    icon = "__base__/graphics/icons/stone-brick.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "s",
    allow_decomposition = false,
}:add_unlock("concrete")

RECIPE{
    type = "recipe",
    name = "oleochemicals-distilation",
    categories = {"distilator"},
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "fluid", name = "oleochemicals", amount = 250},
        {type = "fluid", name = "water",         amount = 400}, --bob oxygen
    },
    results = {
        {type = "fluid", name = "syngas",        amount = 500},
        {type = "fluid", name = "petroleum-gas", amount = 100},
        {type = "fluid", name = "acidgas",       amount = 100},
        {type = "item",  name = "coal",          amount = 10},
    },
    main_product = "syngas",
    icon = "__pycoalprocessinggraphics__/graphics/icons/oleochemicals-distilation.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "i",
}:add_unlock("advanced-oil-processing")

if mods.pyrawores then
    RECIPE("oleochemicals-distilation"):replace_result_unsafe("coal", "raw-coal", 4)
    RECIPE("oleochemicals-distilation"):replace_ingredient_unsafe("water", {type = "fluid", name = "oxygen", amount = 400})
end

RECIPE{
    type = "recipe",
    name = "oleo-gasification",
    categories = {"gasifier"},
    enabled = false,
    energy_required = 3.0,
    ingredients = {
        {type = "fluid", name = "oleochemicals", amount = 200},
        {type = "fluid", name = "syngas",        amount = 200},
        {type = "fluid", name = "water",         amount = 250}, --bob oxygen
    },
    results = {
        {type = "fluid", name = "aromatics", amount = 200},
        {type = "fluid", name = "tar",       amount = 300},
    },
    main_product = "aromatics",
}:add_unlock("mukmoux")

if mods.pyrawores then
    RECIPE("oleo-gasification"):replace_ingredient_unsafe("water", {type = "fluid", name = "oxygen", amount = 250})
end
--)) Coal Processing 2 ((--

--(( Coal Processing 3 ))--

RECIPE{
    type = "recipe",
    name = "organics-processing",
    categories = {"gasifier"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "organics",      amount = 10},
        {type = "item", name = "nexelit-plate", amount = 5},
    },
    results = {
        {type = "fluid", name = "methanol", amount = 100},
        {type = "fluid", name = "syngas",   amount = 100},
    },
    main_product = "methanol",
    icon = "__pycoalprocessinggraphics__/graphics/icons/methanol.png",
    icon_size = 32,
    subgroup = "py-methanol",
    order = "d",
}:add_unlock("coal-processing-3")

RECIPE{
    type = "recipe",
    name = "sand-casting",
    categories = {"tar"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item",  name = "sand",     amount = 5},
        {type = "fluid", name = "creosote", amount = 20},
    },
    results = {
        {type = "item", name = "sand-casting", amount = 2},
    },
    crafting_machine_tint =
    {
        primary = {r = 0.360, g = 0.250, b = 0.070},
        secondary = {r = 1, g = 1, b = 1},
        tertiary = {r = 0.360, g = 0.250, b = 0.070},
        quaternary = {r = 0.360, g = 0.250, b = 0.070},
    },
    main_product = "sand-casting",
    icon = "__pycoalprocessinggraphics__/graphics/icons/sand-casting.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "a",
}:add_unlock("nexelit")

RECIPE{
    type = "recipe",
    name = "tar-oil",
    categories = {"tar"},
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "item",  name = "nexelit-plate", amount = 2},
        {type = "fluid", name = "tar",           amount = 500},
    },
    results = {
        {type = "fluid", name = "crude-oil", amount = 250},
    },
    main_product = "crude-oil",
    icon = "__pycoalprocessinggraphics__/graphics/icons/tar-oil.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "c",
    crafting_machine_tint = {primary = defines.color.black, secondary = defines.color.white},
}:add_unlock("coal-processing-3") --:add_unlock("fuel-production")

RECIPE{
    type = "recipe",
    name = "slacked-lime",
    categories = {"chemistry"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "lime",  amount = 5},
        {type = "fluid", name = "water", amount = 200},
    },
    results = {
        {type = "fluid", name = "slacked-lime", amount = 50},
    },
    main_product = "slacked-lime",
    icon = "__pycoalprocessinggraphics__/graphics/icons/slacked-lime.png",
    icon_size = 32,
    subgroup = "py-items",
    order = "e",
}:add_unlock("filtration-mk02")

--[[
RECIPE {
    type = "recipe",
    name = "oleo-solidfuel",
    categories = {"methanol"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "oleochemicals", amount = 20}
    },
    results = {
        {type = "item", name = "solid-fuel", amount = 1}
    },
    main_product = "solid-fuel",
    icon = "__pycoalprocessinggraphics__/graphics/icons/oleo-solid-fuel.png",
    icon_size = 32,
    subgroup = "py-fluid-handling",
    order = "c"
}:add_unlock("coal-processing-3")
]]
--

RECIPE{
    type = "recipe",
    name = "coaldust-ash",
    categories = {"hpf"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "coal-dust", amount = 12},
    },
    results = {
        {type = "item", name = "ash", amount = 1},
    },
    icon = "__pycoalprocessinggraphics__/graphics/icons/ash.png",
    icon_size = 64,
    subgroup = "py-items",
    order = "g",
}:add_unlock("coal-processing-3")


--)) Coal Processing 3 ((--
