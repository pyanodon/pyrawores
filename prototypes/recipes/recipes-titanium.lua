RECIPE{
    type = "recipe",
    name = "grade-1-ti",
    categories = {"solid-separator"},
    --pyFE screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "ore-titanium", amount = 5},
    },
    results = {
        {type = "item", name = "grade-1-ti", amount = 1},
        {type = "item", name = "grade-2-ti", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-1-ti",
    icon = "__pyraworesgraphics__/graphics/icons/ore-titanium-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk01")

RECIPE{
    type = "recipe",
    name = "grade-2-ti-crush",
    categories = {"crusher"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "grade-2-ti", amount = 1},
    },
    results = {
        {type = "item", name = "stone",      amount = 1},
        {type = "item", name = "grade-1-ti", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-1-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk01")

RECIPE{
    type = "recipe",
    name = "grade-3-ti",
    categories = {"solid-separator"},
    --pyFE screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "grade-1-ti", amount = 3},
    },
    results = {
        {type = "item", name = "grade-3-ti", amount = 1},
        {type = "item", name = "ti-rejects", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-3-ti",
    icon = "__pyraworesgraphics__/graphics/icons/grade-1-ti-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk01")

RECIPE{
    type = "recipe",
    name = "ti-rejects-recrush",
    categories = {"crusher"},
    --pyFE secondary-crusher
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "ti-rejects", amount = 1},
    },
    results = {
        {type = "item", name = "gravel",     amount = 1},
        {type = "item", name = "grade-3-ti", amount = 1, independent_probability = 0.3},
    },
    main_product = "grade-3-ti",
    icon = "__pyraworesgraphics__/graphics/icons/recrush-ti-rejects.png",
    icon_size = 32,
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk01")

RECIPE{
    type = "recipe",
    name = "grade-4-ti",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "grade-3-ti", amount = 2},
    },
    results = {
        {type = "item", name = "grade-4-ti", amount = 1},
    },
    main_product = "grade-4-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "powdered-ti",
    categories = {"chemistry"}, --pyFE jig
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "grade-4-ti", amount = 2},
        {type = "fluid", name = "water",      amount = 100},
        {type = "fluid", name = "mibc",       amount = 100},
    },
    results = {
        {type = "item",  name = "powdered-ti", amount = 2},
        {type = "fluid", name = "ti-pulp-03",  amount = 60},
        {type = "fluid", name = "tailings",    amount = 40},
    },
    main_product = "powdered-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "ti-enriched-dust",
    categories = {"solid-separator"},
    --pyFE screener
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "powdered-ti", amount = 1},
    },
    results = {
        {type = "item", name = "ti-enriched-dust", amount = 1},
        {type = "item", name = "ti-rejects",       amount = 1, independent_probability = 0.5},
    },
    main_product = "ti-enriched-dust",
    icon = "__pyraworesgraphics__/graphics/icons/powdered-ti-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "high-grade-ti-powder",
    categories = {"evaporator"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "purified-ti-pulp", amount = 100},
    },
    results = {
        {type = "item", name = "high-grade-ti-powder", amount = 1},
    },
    main_product = "high-grade-ti-powder",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "concentrated-ti",
    categories = {"solid-separator"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "high-grade-ti-powder", amount = 1},
    },
    results = {
        {type = "item", name = "concentrated-ti", amount = 1},
        {type = "item", name = "nexelit-ore",     amount = 1, independent_probability = 0.5},
        {type = "item", name = "iron-oxide",      amount = 1, independent_probability = 0.5},
    },
    main_product = "concentrated-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "high-grade-ti",
    categories = {"electrolyzer"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "concentrated-ti", amount = 1},
        {type = "item", name = "aluminium-plate", amount = 2},
        --pyht graphite
    },
    results = {
        {type = "item", name = "high-grade-ti", amount = 1},
    },
    main_product = "high-grade-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk03")

--SINTER and DRP IMPROVEMENTS

RECIPE{
    type = "recipe",
    name = "reduction-titanium",
    categories = {"drp"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "high-grade-ti",  amount = 1},
        {type = "item",  name = "sodium-sulfate", amount = 2},
        {type = "fluid", name = "diesel",         amount = 50},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "reduced-ti", amount = 1},
    },
    main_product = "reduced-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk04")

RECIPE{
    type = "recipe",
    name = "sinter-titanium-2",
    categories = {"sinter"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "reduced-ti", amount = 1},
        {type = "item",  name = "lime",       amount = 3},
        {type = "fluid", name = "syngas",     amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "sintered-ti", amount = 2},
    },
    main_product = "sintered-ti",
    subgroup = "py-rawores-titanium",
}:add_unlock("titanium-mk05")

--MOLTEN VERSION


RECIPE{
    type = "recipe",
    name = "molten-titanium-01",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "ti-enriched-dust", amount = 2},
        {type = "item",  name = "limestone",        amount = 3},
        {type = "fluid", name = "heavy-oil",        amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-titanium", amount = 40},
    },
    main_product = "molten-titanium",
    icons = py.composite_icon("molten-titanium", "ti-enriched-dust"),
    subgroup = "py-rawores-titanium",
    order = "bae",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "molten-titanium-02",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "concentrated-ti", amount = 1},
        {type = "item",  name = "limestone",       amount = 3},
        {type = "fluid", name = "heavy-oil",       amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-titanium", amount = 510},
    },
    main_product = "molten-titanium",
    icons = py.composite_icon("molten-titanium", "concentrated-ti"),
    subgroup = "py-rawores-titanium",
    order = "bad",
}:add_unlock("titanium-mk02")

RECIPE{
    type = "recipe",
    name = "molten-titanium-03",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "high-grade-ti", amount = 1},
        {type = "item",  name = "limestone",     amount = 3},
        {type = "fluid", name = "heavy-oil",     amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-titanium", amount = 600},
    },
    main_product = "molten-titanium",
    icons = py.composite_icon("molten-titanium", "high-grade-ti"),
    subgroup = "py-rawores-titanium",
    order = "bac",
}:add_unlock("titanium-mk03")

RECIPE{
    type = "recipe",
    name = "molten-titanium-04",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "reduced-ti", amount = 1},
        {type = "item",  name = "limestone",  amount = 3},
        {type = "fluid", name = "heavy-oil",  amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-titanium", amount = 650},
    },
    main_product = "molten-titanium",
    icons = py.composite_icon("molten-titanium", "reduced-ti"),
    subgroup = "py-rawores-titanium",
    order = "bab",
}:add_unlock("titanium-mk04")

RECIPE{
    type = "recipe",
    name = "molten-titanium-05",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "sintered-ti", amount = 1},
        {type = "item",  name = "limestone",   amount = 3},
        {type = "fluid", name = "heavy-oil",   amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-titanium", amount = 400},
    },
    main_product = "molten-titanium",
    icons = py.composite_icon("molten-titanium", "sintered-ti"),
    subgroup = "py-rawores-titanium",
    order = "baa",
}:add_unlock("titanium-mk05")

--CASTINGS

RECIPE{
    type = "recipe",
    name = "titanium-plate-3",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-titanium", amount = 100},
        {type = "item",  name = "sand-casting",    amount = 1},
    },
    results = {
        {type = "item", name = "titanium-plate", amount = 20},
    },
    main_product = "titanium-plate",
    icons = py.composite_icon("titanium-plate", "molten-titanium"),
    subgroup = "py-rawores-titanium",
    order = "aaa",
}:add_unlock("titanium-mk02")

--INITIAL PLATE

RECIPE{
    type = "recipe",
    name = "titanium-plate-1",
    categories = {"smelting"},
    enabled = false,
    energy_required = 60,
    ingredients = {
        {type = "item", name = "ore-titanium", amount = 40},
    },
    results = {
        {type = "item", name = "titanium-plate", amount = 4},
    },
    main_product = "titanium-plate",
    icons = py.composite_icon("titanium-plate", "ore-titanium"),
    subgroup = "py-rawores-titanium",
    order = "aad",
}:add_unlock("coal-processing-1")

--PLATES

RECIPE{
    type = "recipe",
    name = "titanium-plate-2",
    categories = {"smelting"},
    enabled = false,
    energy_required = 25,
    ingredients = {
        {type = "item", name = "grade-3-ti", amount = 5},
    },
    results = {
        {type = "item", name = "titanium-plate", amount = 10},
    },
    main_product = "titanium-plate",
    icons = py.composite_icon("titanium-plate", "grade-3-ti"),
    subgroup = "py-rawores-titanium",
    order = "aac",
}:add_unlock("titanium-mk01")

RECIPE{
    type = "recipe",
    name = "titanium-plate-4",
    categories = {"smelting"},
    enabled = false,
    energy_required = 35,
    ingredients = {
        {type = "item", name = "grade-4-ti", amount = 28},
    },
    results = {
        {type = "item", name = "titanium-plate", amount = 147},
    },
    main_product = "titanium-plate",
    icons = py.composite_icon("titanium-plate", "grade-4-ti"),
    subgroup = "py-rawores-titanium",
    order = "aab",
}:add_unlock("titanium-mk02")
