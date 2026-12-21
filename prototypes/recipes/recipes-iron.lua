---PROCESSING RECIPES---

ITEM("iron-plate"):set("icon", "__pyraworesgraphics__/graphics/icons/iron-plate.png")
ITEM("iron-plate"):set("icon_size", 32)
RECIPE("iron-plate"):set("icons", py.composite_icon("iron-plate", "iron-ore"))

RECIPE{
    type = "recipe",
    name = "grade-1-iron-crush",
    categories = {"crusher"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "iron-ore", amount = 5},
    },
    results = {
        {type = "item", name = "stone",              amount = 1},
        {type = "item", name = "processed-iron-ore", amount = 3},
    },
    main_product = "processed-iron-ore",
    icon = "__pycoalprocessinggraphics__/graphics/icons/crush-iron.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("crusher")

RECIPE{
    type = "recipe",
    name = "grade-2-iron",
    categories = {"solid-separator"}, --pyfe screener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "processed-iron-ore", amount = 5},
    },
    results = {
        {type = "item", name = "grade-1-iron", amount = 1},
        {type = "item", name = "grade-2-iron", amount = 1, independent_probability = 0.5},
        {type = "item", name = "grade-3-iron", amount = 1, independent_probability = 0.5},
    },
    main_product = "grade-1-iron",
    icon = "__pyraworesgraphics__/graphics/icons/processed-iron-ore-screening.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "grade-3-iron-processing",
    categories = {"solid-separator"}, --pyfe secondary-crusher
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "grade-3-iron", amount = 1},
    },
    results = {
        {type = "item", name = "grade-2-iron", amount = 1},
    },
    main_product = "grade-2-iron",
    icon = "__pyraworesgraphics__/graphics/icons/recrush-grade-3-iron.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "grade-2-crush",
    categories = {"impact-crusher"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "item", name = "grade-2-iron", amount = 1},
    },
    results = {
        {type = "item", name = "gravel",       amount = 1, independent_probability = 0.5},
        {type = "item", name = "grade-1-iron", amount = 1},
    },
    main_product = "grade-1-iron",
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "iron-ore-dust",
    categories = {"ball-mill"}, --pyfe screener
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "grade-1-iron", amount = 1},
    },
    results = {
        {type = "item", name = "iron-ore-dust", amount = 1},
    },
    main_product = "iron-ore-dust",
    icon = "__pyraworesgraphics__/graphics/icons/iron-ore-dust.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "iron-concentrate",
    categories = {"chemistry"}, --pyfe jig
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "iron-pulp-01", amount = 100},
        {type = "fluid", name = "water",        amount = 100},
    },
    results = {
        {type = "item",  name = "iron-concentrate", amount = 1},
        {type = "fluid", name = "tailings",         amount = 100},
        {type = "fluid", name = "coal-slurry",      amount = 50},
    },
    main_product = "iron-concentrate",
    icon = "__pyraworesgraphics__/graphics/icons/iron-concentrate.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk03")

RECIPE{
    type = "recipe",
    name = "iron-ore-dust-2",
    categories = {"ball-mill"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item", name = "iron-concentrate", amount = 1},
    },
    results = {
        {type = "item", name = "iron-ore-dust",         amount = 1, independent_probability = 0.3},
        {type = "item", name = "iron-dust-concentrate", amount = 1, independent_probability = 0.5},
    },
    main_product = "iron-dust-concentrate",
    icon = "__pyraworesgraphics__/graphics/icons/iron-dust-concentrate.png",
    icon_size = 32,
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk03")

RECIPE{
    type = "recipe",
    name = "unslimed-iron",
    categories = {"hydroclassifier"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "iron-slime", amount = 100},
        {type = "fluid", name = "water",      amount = 200},
    },
    results = {
        {type = "fluid", name = "tailings",      amount = 100},
        {type = "item",  name = "unslimed-iron", amount = 1},
    },
    main_product = "unslimed-iron",
    icons = py.composite_icon("unslimed-iron", "iron-slime"),
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "unslimed-iron-2",
    categories = {"hydroclassifier"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "iron-pulp-01", amount = 300},
        {type = "fluid", name = "water",        amount = 200},
    },
    results = {
        {type = "fluid", name = "tailings",      amount = 100},
        {type = "item",  name = "unslimed-iron", amount = 1},
    },
    main_product = "unslimed-iron",
    icons = py.composite_icon("unslimed-iron", "iron-pulp-01"),
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "iron-pulp-06-thickener",
    categories = {"chemistry"}, --pyfe thickener
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "iron-pulp-06", amount = 100},
    },
    results = {
        {type = "fluid", name = "tailings",     amount = 50},
        {type = "fluid", name = "iron-pulp-07", amount = 50},
    },
    main_product = "iron-pulp-07",
    subgroup = "py-rawores-iron",
    order = "q-2",
}:add_unlock("iron-mk03")

RECIPE{
    type = "recipe",
    name = "high-grade-iron",
    categories = {"carbonfilter"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "fluid", name = "iron-pulp-07",     amount = 450},
        {type = "item",  name = "filtration-media", amount = 1},
    },
    results = {
        {type = "item", name = "high-grade-iron", amount = 7},
    },
    main_product = "high-grade-iron",
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk03")



--SINTER and DRP IMPROVEMENTS

RECIPE{
    type = "recipe",
    name = "reduction-iron",
    categories = {"drp"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item",  name = "high-grade-iron", amount = 1},
        {type = "item",  name = "sodium-sulfate",  amount = 2},
        {type = "fluid", name = "diesel",          amount = 50},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "reduced-iron", amount = 1},
    },
    main_product = "reduced-iron",
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk04")

RECIPE{
    type = "recipe",
    name = "sinter-iron-2",
    categories = {"sinter"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "reduced-iron", amount = 1},
        {type = "item",  name = "lime",         amount = 3},
        {type = "fluid", name = "syngas",       amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "sintered-iron", amount = 2},
    },
    main_product = "sintered-iron",
    subgroup = "py-rawores-iron",
}:add_unlock("iron-mk05")



--MOLTEN VERSION


RECIPE{
    type = "recipe",
    name = "molten-iron-05",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "processed-iron-ore", amount = 5},
        {type = "item",  name = "borax",              amount = 3},
        {type = "fluid", name = "oxygen",             amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-iron", amount = 10},
    },
    main_product = "molten-iron",
    icons = py.composite_icon("molten-iron", "processed-iron-ore"),
    subgroup = "py-rawores-iron",
    order = "bae",
}:add_unlock("iron-mk01")

RECIPE{
    type = "recipe",
    name = "molten-iron-06",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "unslimed-iron", amount = 1},
        {type = "item",  name = "borax",         amount = 3},
        {type = "fluid", name = "oxygen",        amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-iron", amount = 40},
    },
    main_product = "molten-iron",
    icons = py.composite_icon("molten-iron", "unslimed-iron"),
    subgroup = "py-rawores-iron",
    order = "bad",
}:add_unlock("iron-mk02")

RECIPE{
    type = "recipe",
    name = "molten-iron-03",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "high-grade-iron", amount = 1},
        {type = "item",  name = "borax",           amount = 3},
        {type = "fluid", name = "oxygen",          amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-iron", amount = 150},
    },
    main_product = "molten-iron",
    icons = py.composite_icon("molten-iron", "high-grade-iron"),
    subgroup = "py-rawores-iron",
    order = "bac",
}:add_unlock("iron-mk03")


RECIPE{
    type = "recipe",
    name = "molten-iron-02",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "reduced-iron", amount = 1},
        {type = "item",  name = "borax",        amount = 3},
        {type = "fluid", name = "oxygen",       amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-iron", amount = 200},
    },
    main_product = "molten-iron",
    icons = py.composite_icon("molten-iron", "reduced-iron"),
    subgroup = "py-rawores-iron",
    order = "bab",
}:add_unlock("iron-mk04")

RECIPE{
    type = "recipe",
    name = "molten-iron-01",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "sintered-iron", amount = 1},
        {type = "item",  name = "borax",         amount = 3},
        {type = "fluid", name = "oxygen",        amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-iron", amount = 150},
    },
    main_product = "molten-iron",
    icons = py.composite_icon("molten-iron", "sintered-iron"),
    subgroup = "py-rawores-iron",
    order = "baa",
}:add_unlock("iron-mk05")



----PLATES----

RECIPE{
    type = "recipe",
    name = "iron-plate-1",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-iron",  amount = 100},
        {type = "item",  name = "borax",        amount = 3},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "iron-plate", amount = 60},
    },
    main_product = "iron-plate",
    icons = py.composite_icon("iron-plate", "molten-iron"),
    subgroup = "py-rawores-iron",
    order = "aaa",
}:add_unlock("iron-mk01")

---EXTRA PLATE---

RECIPE{
    type = "recipe",
    name = "low-grade-smelting-iron",
    categories = {"smelting"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "item", name = "processed-iron-ore", amount = 3},
    },
    results = {
        {type = "item", name = "iron-plate", amount = 1},
    },
    main_product = "iron-plate",
    icons = py.composite_icon("iron-plate", "processed-iron-ore"),
    subgroup = "py-rawores-iron",
    order = "aab",
}:add_unlock("crusher")
