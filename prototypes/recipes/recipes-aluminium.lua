---PROCESSING RECIPES---

RECIPE{
    type = "recipe",
    name = "powdered-aluminium",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "ore-aluminium", amount = 5},
    },
    results = {
        {type = "item", name = "powdered-aluminium", amount = 1},
        {type = "item", name = "gravel",             amount = 1, independent_probability = 0.5},
    },
    main_product = "powdered-aluminium",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk01")

RECIPE{
    type = "recipe",
    name = "sodium-aluminate",
    categories = {"hydroclassifier"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "al-pulp-04",       amount = 300},
        {type = "fluid", name = "water",            amount = 300},
        {type = "item",  name = "sodium-hydroxide", amount = 5},
        {type = "item",  name = "starch",           amount = 5},
        {type = "item",  name = "sodium-chlorate",  amount = 5},
    },
    results = {
        {type = "item",  name = "sodium-aluminate", amount = 4},
        {type = "fluid", name = "al-tailings",      amount = 50},
    },
    main_product = "sodium-aluminate",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk03")

RECIPE{
    type = "recipe",
    name = "crystalized-sodium-aluminate",
    categories = {"evaporator"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item",  name = "sodium-aluminate", amount = 8},
        {type = "fluid", name = "pressured-air",    amount = 500}, --pyfe pressured air
    },
    results = {
        {type = "item", name = "crystalized-sodium-aluminate", amount = 2},
    },
    main_product = "crystalized-sodium-aluminate",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk03")

RECIPE{
    type = "recipe",
    name = "high-grade-alumina",
    categories = {"electrolyzer"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "crystalized-sodium-aluminate", amount = 1},
        --pyht graphite
        {type = "item", name = "sodium-hydroxide",             amount = 8},
        {type = "item", name = "nichrome",                     amount = 2},
    },
    results = {
        {type = "item",  name = "high-grade-alumina", amount = 1},
        {type = "fluid", name = "water",              amount = 50},
    },
    main_product = "high-grade-alumina",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk03")

if mods.pyhightech then
    RECIPE("high-grade-alumina"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

--SINTER and DRP IMPROVEMENTS

RECIPE{
    type = "recipe",
    name = "reduction-aluminium",
    categories = {"drp"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item",  name = "high-grade-alumina", amount = 1},
        {type = "item",  name = "iron-oxide",         amount = 2},
        {type = "fluid", name = "diesel",             amount = 50},
        {type = "fluid", name = "pressured-air",      amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "reduced-aluminium", amount = 1},
    },
    main_product = "reduced-aluminium",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk04")

RECIPE{
    type = "recipe",
    name = "sinter-aluminium-2",
    categories = {"sinter"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "reduced-aluminium", amount = 1},
        {type = "item",  name = "lime",              amount = 3},
        {type = "fluid", name = "syngas",            amount = 100},
        {type = "fluid", name = "pressured-air",     amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "sintered-aluminium", amount = 2},
    },
    main_product = "sintered-aluminium",
    subgroup = "py-rawores-aluminium",
}:add_unlock("aluminium-mk05")

--MOLTEN VERSION

RECIPE{
    type = "recipe",
    name = "molten-aluminium-01",
    categories = {"eaf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "powdered-aluminium", amount = 2},
        {type = "item", name = "borax",              amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 10},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "powdered-aluminium"),
    subgroup = "py-rawores-aluminium",
    order = "baf",
}:add_unlock("aluminium-mk01")

if mods.pyhightech then
    RECIPE("molten-aluminium-01"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

RECIPE{
    type = "recipe",
    name = "molten-aluminium-02",
    categories = {"eaf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "al-pulp-02", amount = 100},
        {type = "item",  name = "borax",      amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 50},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "al-pulp-02"),
    subgroup = "py-rawores-aluminium",
    order = "bae",
}:add_unlock("aluminium-mk02")

if mods.pyhightech then
    RECIPE("molten-aluminium-02"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

RECIPE{
    type = "recipe",
    name = "molten-aluminium-03",
    categories = {"eaf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "crystalized-sodium-aluminate", amount = 1},
        {type = "item", name = "borax",                        amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 375},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "crystalized-sodium-aluminate"),
    subgroup = "py-rawores-aluminium",
    order = "bad",
}:add_unlock("aluminium-mk03")

if mods.pyhightech then
    RECIPE("molten-aluminium-03"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

RECIPE{
    type = "recipe",
    name = "molten-aluminium-03-2",
    categories = {"eaf"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "high-grade-alumina", amount = 1},
        {type = "item", name = "borax",              amount = 3},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 470},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "high-grade-alumina"),
    subgroup = "py-rawores-aluminium",
    order = "bac",
}:add_unlock("aluminium-mk03")

if mods.pyhightech then
    RECIPE("molten-aluminium-03-2"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

RECIPE{
    type = "recipe",
    name = "molten-aluminium-04",
    categories = {"eaf"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "reduced-aluminium", amount = 1},
        {type = "item",  name = "borax",             amount = 3},
        {type = "fluid", name = "heavy-oil",         amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 600},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "reduced-aluminium"),
    subgroup = "py-rawores-aluminium",
    order = "bab",
}:add_unlock("aluminium-mk04")

if mods.pyhightech then
    RECIPE("molten-aluminium-04"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

RECIPE{
    type = "recipe",
    name = "molten-aluminium-05",
    categories = {"eaf"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "sintered-aluminium", amount = 1},
        {type = "item",  name = "borax",              amount = 3},
        {type = "fluid", name = "heavy-oil",          amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-aluminium", amount = 440},
    },
    main_product = "molten-aluminium",
    icons = py.composite_icon("molten-aluminium", "sintered-aluminium"),
    subgroup = "py-rawores-aluminium",
    order = "baa",
}:add_unlock("aluminium-mk05")

if mods.pyhightech then
    RECIPE("molten-aluminium-05"):add_ingredient_unsafe{type = "item", name = "graphite", amount = 3}
end

----PLATES----

RECIPE{
    type = "recipe",
    name = "aluminium-plate-3",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-aluminium", amount = 100},
        {type = "item",  name = "sand-casting",     amount = 1},
    },
    results = {
        {type = "item", name = "aluminium-plate", amount = 50},
    },
    main_product = "aluminium-plate",
    icons = py.composite_icon("aluminium-plate", "molten-aluminium"),
    subgroup = "py-rawores-aluminium",
    order = "aaa",
}:add_unlock("aluminium-mk01")

---INITIAL PLATE---

RECIPE{
    type = "recipe",
    name = "aluminium-plate-1",
    categories = {"smelting"},
    enabled = true,
    energy_required = 6,
    ingredients = {
        {type = "item", name = "ore-aluminium", amount = 10},
    },
    results = {
        {type = "item", name = "aluminium-plate", amount = 1},
    },
    main_product = "aluminium-plate",
    icons = py.composite_icon("aluminium-plate", "ore-aluminium"),
    subgroup = "py-rawores-aluminium",
    order = "aab",
}
