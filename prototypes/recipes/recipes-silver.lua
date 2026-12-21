--SINTER and DRP IMPROVEMENTS

RECIPE{
    type = "recipe",
    name = "reduction-silver",
    categories = {"drp"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "high-grade-silver", amount = 1},
        {type = "item",  name = "sodium-sulfate",    amount = 2},
        {type = "fluid", name = "diesel",            amount = 50},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "reduced-silver", amount = 1},
    },
    main_product = "reduced-silver",
    subgroup = "py-rawores-silver",
}:add_unlock("silver-mk04")

RECIPE{
    type = "recipe",
    name = "sinter-silver-2",
    categories = {"sinter"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "reduced-silver", amount = 1},
        {type = "item",  name = "lime",           amount = 3},
        {type = "fluid", name = "syngas",         amount = 100},
        --pyfe pressured air
    },
    results = {
        {type = "item", name = "sintered-silver", amount = 2},
    },
    main_product = "sintered-silver",
    subgroup = "py-rawores-silver",
}:add_unlock("silver-mk05")

--MOLTEN VERSION


RECIPE{
    type = "recipe",
    name = "molten-silver-01",
    categories = {"bof"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item",  name = "lead-refined-dust-03", amount = 2},
        {type = "item",  name = "borax",                amount = 2},
        {type = "fluid", name = "oxygen",               amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-silver", amount = 20},
    },
    main_product = "molten-silver",
    icons = py.composite_icon("molten-silver", "lead-refined-dust-03"),
    subgroup = "py-rawores-silver",
    order = "bad",
}:add_unlock("silver-mk02")

RECIPE{
    type = "recipe",
    name = "molten-silver-02",
    categories = {"bof"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "high-grade-silver", amount = 1},
        {type = "item",  name = "borax",             amount = 3},
        {type = "fluid", name = "oxygen",            amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-silver", amount = 450},
    },
    main_product = "molten-silver",
    icons = py.composite_icon("molten-silver", "high-grade-silver"),
    subgroup = "py-rawores-silver",
    order = "bac",
}:add_unlock("silver-mk03")

RECIPE{
    type = "recipe",
    name = "molten-silver-03",
    categories = {"bof"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "item",  name = "reduced-silver", amount = 1},
        {type = "item",  name = "borax",          amount = 3},
        {type = "fluid", name = "oxygen",         amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-silver", amount = 975},
    },
    main_product = "molten-silver",
    icons = py.composite_icon("molten-silver", "reduced-silver"),
    subgroup = "py-rawores-silver",
    order = "bab",
}:add_unlock("silver-mk04")

RECIPE{
    type = "recipe",
    name = "molten-silver-04",
    categories = {"bof"},
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item",  name = "sintered-silver", amount = 1},
        {type = "item",  name = "borax",           amount = 3},
        {type = "fluid", name = "oxygen",          amount = 60},
    },
    results = {
        {type = "fluid", name = "molten-silver", amount = 650},
    },
    main_product = "molten-silver",
    icons = py.composite_icon("molten-silver", "sintered-silver"),
    subgroup = "py-rawores-silver",
    order = "baa",
}:add_unlock("silver-mk05")


--CASTINGS


RECIPE{
    type = "recipe",
    name = "silver-plate-3",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-silver", amount = 100},
        {type = "item",  name = "sand-casting",  amount = 1},
    },
    results = {
        {type = "item", name = "silver-plate", amount = 10},
    },
    main_product = "silver-plate",
    icons = py.composite_icon("silver-plate", "molten-silver"),
    subgroup = "py-rawores-silver",
    order = "aaa",
}:add_unlock("silver-mk02")


--INITIAL PLATE


RECIPE{
    type = "recipe",
    name = "silver-plate-1",
    categories = {"smelting"},
    enabled = false,
    energy_required = 45,
    ingredients = {
        {type = "item", name = "lead-dust", amount = 27},
    },
    results = {
        {type = "item", name = "silver-plate", amount = 9},
    },
    subgroup = "py-rawores-silver",
    icons = py.composite_icon("silver-plate", "lead-dust"),
    order = "aac",
}:add_unlock("silver-mk01")

--PLATES

RECIPE{
    type = "recipe",
    name = "silver-plate-2",
    categories = {"advanced-foundry"},
    enabled = false,
    energy_required = 1,
    ingredients = {
        {type = "fluid", name = "sl-01",        amount = 100},
        {type = "item",  name = "sand-casting", amount = 1},
        {type = "item",  name = "fuelrod-mk01", amount = 1},
        {type = "item",  name = "borax",        amount = 3},
    },
    results = {
        {type = "item", name = "silver-plate", amount = 4},
    },
    subgroup = "py-rawores-silver",
    icons = py.composite_icon("silver-plate", "sl-01"),
    order = "aab",
}:add_unlock("silver-mk02")
