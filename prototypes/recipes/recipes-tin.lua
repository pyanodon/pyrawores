RECIPE {
    type = "recipe",
    name = "grade-1-tin",
    categories = {"screener"}, --pyFE screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "ore-tin", amount = 5}
    },
    results = {
        {type = "item", name = "grade-1-tin", amount = 1},
        {type = "item", name = "grade-2-tin", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-1-tin",
    icon = "__pyraworesgraphics__/graphics/icons/ore-tin-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk01")

RECIPE {
    type = "recipe",
    name = "grade-2-crush-tin",
    categories = {"crusher"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "grade-2-tin", amount = 1}
    },
    results = {
        {type = "item", name = "grade-1-tin", amount = 1, independent_probability = 0.5},
        {type = "item", name = "stone",       amount = 1}
    },
    main_product = "grade-1-tin",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk01")

RECIPE {
    type = "recipe",
    name = "grade-3-tin",
    categories = {"screener"}, --pyFE screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "grade-1-tin", amount = 2},
    },
    results = {
        {type = "item", name = "grade-3-tin",     amount = 1},
        {type = "item", name = "tin-ore-rejects", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-3-tin",
    icon = "__pyraworesgraphics__/graphics/icons/grade-1-tin-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk02")

RECIPE {
    type = "recipe",
    name = "tin-ore-rejects",
    categories = {"secondary-crusher"}, --pyFE secondary crusher
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "tin-ore-rejects", amount = 1},
    },
    results = {
        {type = "item", name = "grade-1-tin", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-1-tin",
    icon = "__pyraworesgraphics__/graphics/icons/recrush-tin-ore-rejects.png",
    icon_size = 32,
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk02")

RECIPE {
    type = "recipe",
    name = "wash-grade-3-tin",
    categories = {"washer"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "grade-3-tin", amount = 1},
        {type = "fluid", name = "water",       amount = 100},
    },
    results = {
        {type = "item",  name = "grade-4-tin", amount = 1},
        {type = "fluid", name = "tailings",    amount = 100},
    },
    main_product = "grade-4-tin",
    icon = "__pyraworesgraphics__/graphics/icons/wash-grade-3-tin.png",
    icon_size = 32,
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk02")

RECIPE {
    type = "recipe",
    name = "ball-grade-4-tin",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "grade-4-tin", amount = 1},
    },
    results = {
        {type = "item", name = "tin-dust", amount = 1},
    },
    main_product = "tin-dust",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk02")

RECIPE {
    type = "recipe",
    name = "powdered-tin",
    categories = {"screener"}, --pyFE screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "tin-rejects", amount = 1},
    },
    results = {
        {type = "item", name = "powdered-tin",  amount = 1},
        {type = "item", name = "tailings-dust", amount = 1},
    },
    main_product = "powdered-tin",
    icon = "__pyraworesgraphics__/graphics/icons/tin-rejects-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "tin-concentrate",
    categories = {"jig"}, --pyfe jig
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "tin-dust", amount = 1},
        {type = "fluid", name = "mibc",     amount = 75},
        {type = "fluid", name = "water",    amount = 100},
    },
    results = {
        {type = "item", name = "tin-rejects",     amount = 1},
        {type = "item", name = "tin-concentrate", amount = 1, independent_probability = 0.2},
    },
    main_product = "tin-concentrate",
    icons = py.composite_icon("tin-concentrate", "tin-dust"),
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "tin-concentrate-2",
    categories = {"scrubber"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "sand",            amount = 10},
        {type = "fluid", name = "water",           amount = 100},
        {type = "fluid", name = "tin-bottom-pulp", amount = 100},
    },
    results = {
        {type = "fluid", name = "tailings",        amount = 50},
        {type = "item",  name = "tin-concentrate", amount = 1, independent_probability = 0.75},
    },
    main_product = "tin-concentrate",
    icons = py.composite_icon("tin-concentrate", "tin-bottom-pulp"),
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "tin-concentrate-3",
    categories = {"grease"}, --pyfe grease table
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "filtration-media", amount = 1},
        {type = "fluid", name = "tin-pulp-01",      amount = 450},
        {type = "fluid", name = "grease",           amount = 50}, --pyfe grease
    },
    results = {
        {type = "fluid", name = "lubricant",       amount = 50},
        {type = "item",  name = "tin-concentrate", amount = 5},
    },
    main_product = "tin-concentrate",
    icons = py.composite_icon("tin-concentrate", "tin-pulp-01"),
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "high-tin-concentrate",
    categories = {"classifier"},
    enabled = false,
    energy_required = 3.5,
    ingredients = {
        {type = "item", name = "tin-concentrate", amount = 1},
    },
    results = {
        {type = "item", name = "high-tin-concentrate", amount = 2},
        {type = "item", name = "sand",                 amount = 1},
    },
    main_product = "high-tin-concentrate",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "high-tin-mix",
    categories = {"evaporator"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "tin-pulp-03", amount = 100},
    },
    results = {
        {type = "item", name = "high-tin-mix", amount = 4},
    },
    main_product = "high-tin-mix",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "high-grade-tin",
    categories = {"solid-separator"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "high-tin-mix", amount = 2},
    },
    results = {
        {type = "item", name = "high-grade-tin", amount = 1},
        {type = "item", name = "iron-ore-dust",  amount = 1, independent_probability = 0.5},
    },
    main_product = "high-grade-tin",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk03")


--SINTER and DRP IMPROVEMENTS

RECIPE {
    type = "recipe",
    name = "reduction-tin",
    categories = {"drp"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "high-grade-tin", amount = 1},
        {type = "item",  name = "sodium-sulfate", amount = 1},
        {type = "fluid", name = "diesel",         amount = 50},
        {type = "fluid", name = "pressured-air",  amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "reduced-tin", amount = 1},
    },
    main_product = "reduced-tin",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk04")

RECIPE {
    type = "recipe",
    name = "sinter-tin-2",
    categories = {"sinter"},
    enabled = false,
    energy_required = 8,
    ingredients = {
        {type = "item",  name = "reduced-tin",   amount = 3},
        {type = "item",  name = "lime",          amount = 3},
        {type = "fluid", name = "syngas",        amount = 100},
        {type = "fluid", name = "pressured-air", amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "sintered-tin", amount = 6},
    },
    main_product = "sintered-tin",
    subgroup = "py-rawores-tin",
}:add_unlock("tin-mk05")

--MOLTEN VERSION

RECIPE {
    type = "recipe",
    name = "molten-tin-01",
    categories = {"eaf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "tin-dust", amount = 6},
        {type = "item", name = "borax",    amount = 4},
    },
    results = {
        {type = "fluid", name = "molten-tin", amount = 30},
    },
    main_product = "molten-tin",
    icons = py.composite_icon("molten-tin", "tin-dust"),
    subgroup = "py-rawores-tin",
    order = "baf"
}:add_unlock("tin-mk02")

if mods.pyhightech then
    RECIPE("molten-tin-01"):add_ingredient_unsafe {type = "item", name = "graphite", amount = 6}
end

-- RECIPE {
--     type = "recipe",
--     name = "molten-tin-02",
--     categories = {"eaf"},
--     enabled = false,
--     energy_required = 8,
--     ingredients = {
--         {type = "item", name = "tin-concentrate", amount = 3},
--         {type = "item", name = "borax", amount = 3},
--     },
--     results = {
--         {type = "fluid", name = "molten-tin", amount = 150},
--     },
--     main_product = "molten-tin",
--     subgroup = "py-rawores-tin",
--     order = "bac"
-- }:add_unlock("tin-mk03")

-- RECIPE {
--     type = "recipe",
--     name = "molten-tin-02-2",
--     categories = {"eaf"},
--     enabled = false,
--     energy_required = 4,
--     ingredients = {
--          {type = "item", name = "borax", amount = 10},
--          {type = "item", name = "high-tin-concentrate", amount = 5},
--     },
--     results = {
--         {type = "fluid", name = "molten-tin", amount = 200},
--     },
--     main_product = "molten-tin",
--     subgroup = "py-rawores-tin",
--     order = "bab"
-- }:add_unlock("tin-mk03")

RECIPE {
    type = "recipe",
    name = "molten-tin-03",
    categories = {"eaf"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "high-grade-tin", amount = 1},
        {type = "item", name = "borax",          amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-tin", amount = 92},
    },
    main_product = "molten-tin",
    icons = py.composite_icon("molten-tin", "high-grade-tin"),
    subgroup = "py-rawores-tin",
    order = "bac"
}:add_unlock("tin-mk03")

if mods.pyhightech then
    RECIPE("molten-tin-03"):add_ingredient_unsafe {type = "item", name = "graphite", amount = 3}
end

RECIPE {
    type = "recipe",
    name = "molten-tin-04",
    categories = {"eaf"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "item", name = "reduced-tin", amount = 2},
        {type = "item", name = "borax",       amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-tin", amount = 250},
    },
    main_product = "molten-tin",
    icons = py.composite_icon("molten-tin", "reduced-tin"),
    subgroup = "py-rawores-tin",
    order = "bab"
}:add_unlock("tin-mk04")

if mods.pyhightech then
    RECIPE("molten-tin-04"):add_ingredient_unsafe {type = "item", name = "graphite", amount = 3}
end

RECIPE {
    type = "recipe",
    name = "molten-tin-05",
    categories = {"eaf"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "sintered-tin", amount = 1},
        {type = "item", name = "borax",        amount = 2},
    },
    results = {
        {type = "fluid", name = "molten-tin", amount = 80},
    },
    main_product = "molten-tin",
    icons = py.composite_icon("molten-tin", "sintered-tin"),
    subgroup = "py-rawores-tin",
    order = "baa"
}:add_unlock("tin-mk05")

if mods.pyhightech then
    RECIPE("molten-tin-05"):add_ingredient_unsafe {type = "item", name = "graphite", amount = 2}
end


--CASTINGS


RECIPE {
    type = "recipe",
    name = "tin-plate-3",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-tin",   amount = 100},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "tin-plate", amount = 50}
    },
    main_product = "tin-plate",
    icons = py.composite_icon("tin-plate", "molten-tin"),
    subgroup = "py-rawores-tin",
    order = "aaa"
}:add_unlock("tin-mk02")


--INITIAL PLATE


RECIPE {
    type = "recipe",
    name = "tin-plate-1",
    categories = {"smelting"},
    enabled = true,
    energy_required = 60,
    ingredients = {
        {type = "item", name = "ore-tin", amount = 40}
    },
    results = {
        {type = "item", name = "tin-plate", amount = 4}
    },
    main_product = "tin-plate",
    icons = py.composite_icon("tin-plate", "ore-tin"),
    subgroup = "py-rawores-tin",
    order = "aad"
}

--PLATES

RECIPE {
    type = "recipe",
    name = "tin-plate-2",
    categories = {"smelting"},
    enabled = false,
    energy_required = 50,
    ingredients = {
        {type = "item", name = "grade-1-tin", amount = 15}
    },
    results = {
        {type = "item", name = "tin-plate", amount = 10}
    },
    main_product = "tin-plate",
    icons = py.composite_icon("tin-plate", "grade-1-tin"),
    subgroup = "py-rawores-tin",
    order = "aac"
}:add_unlock("tin-mk01")

RECIPE {
    type = "recipe",
    name = "tin-plate-4",
    categories = {"smelting"},
    enabled = false,
    energy_required = 20,
    ingredients = {
        {type = "item", name = "grade-4-tin", amount = 4}
    },
    results = {
        {type = "item", name = "tin-plate", amount = 8}
    },
    main_product = "tin-plate",
    icons = py.composite_icon("tin-plate", "grade-4-tin"),
    subgroup = "py-rawores-tin",
    order = "aab"
}:add_unlock("tin-mk02")
