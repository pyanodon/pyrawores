RECIPE{
    type = "recipe",
    name = "casting-gear",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-iron",  amount = 40},
        {type = "item",  name = "borax",        amount = 3},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "iron-gear-wheel", amount = 50},
    },
    main_product = "iron-gear-wheel",
    subgroup = "py-rawores-casting",
    order = "aza",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-pipe",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-iron",  amount = 50},
        {type = "item",  name = "borax",        amount = 3},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "pipe", amount = 30},
    },
    main_product = "pipe",
    subgroup = "py-rawores-casting",
    order = "aze",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-pipe-ug",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-iron",  amount = 250},
        {type = "item",  name = "borax",        amount = 3},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "pipe-to-ground", amount = 20},
    },
    main_product = "pipe-to-ground",
    subgroup = "py-rawores-casting",
    order = "azf",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-sticks",
    categories = {"casting"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "fluid", name = "molten-iron",  amount = 70},
        {type = "item",  name = "borax",        amount = 3},
        {type = "item",  name = "sand-casting", amount = 1},
    },
    results = {
        {type = "item", name = "iron-stick", amount = 100},
    },
    main_product = "iron-stick",
    subgroup = "py-rawores-casting",
    order = "azb",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-copper-cable",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-copper", amount = 50},
        {type = "item",  name = "borax",         amount = 3},
        {type = "item",  name = "sand-casting",  amount = 1},
    },
    results = {
        {type = "item", name = "copper-cable", amount = 110},
    },
    main_product = "copper-cable",
    subgroup = "py-rawores-casting",
    order = "aza",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-tin-cable",
    categories = {"casting"},
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "molten-copper", amount = 50},
        {type = "fluid", name = "molten-tin",    amount = 50},
        {type = "item",  name = "borax",         amount = 3},
        {type = "item",  name = "sand-casting",  amount = 1},
    },
    results = {
        {type = "item", name = "tinned-cable", amount = 55},
    },
    main_product = "tinned-cable",
    subgroup = "py-rawores-casting",
    order = "azb",
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-engine-unit",
    categories = {"casting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "molten-aluminium", amount = 50},
        {type = "item",  name = "duralumin",        amount = 3},
        {type = "item",  name = "sand-casting",     amount = 5},
    },
    results = {
        {type = "item", name = "engine-unit", amount = 10},
    },
    main_product = "engine-unit",
    subgroup = "py-rawores-casting",
    order = "e",
}:add_unlock("casting-mk03")

RECIPE{
    type = "recipe",
    name = "casting-niobium-pipe",
    categories = {"casting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "niobium-complex", amount = 50},
        {type = "item",  name = "sand-casting",    amount = 5},
    },
    results = {
        {type = "item", name = "niobium-pipe", amount = 20},
    },
    main_product = "niobium-pipe",
    subgroup = "py-rawores-casting",
    order = "n",
}:add_unlock("casting-mk03")

RECIPE{
    type = "recipe",
    name = "casting-niobium-pipe-underground",
    categories = {"casting"},
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "niobium-complex", amount = 50},
        {type = "item",  name = "sand-casting",    amount = 5},
    },
    results = {
        {type = "item", name = "niobium-pipe-to-ground", amount = 30},
    },
    main_product = "niobium-pipe-to-ground",
    subgroup = "py-rawores-casting",
    order = "nu",
}:add_unlock("casting-mk03")

RECIPE{
    type = "recipe",
    name = "casting-drill-heads",
    categories = {"casting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "fluid", name = "molten-stainless-steel", amount = 50},
        {type = "fluid", name = "molten-titanium",        amount = 50},
        {type = "fluid", name = "molten-chromium",        amount = 50},
        {type = "item",  name = "sand-casting",           amount = 5},
    },
    results = {
        {type = "item", name = "drill-head", amount = 40},
    },
    main_product = "drill-head",
    subgroup = "py-rawores-casting",
    order = "d",
}:add_unlock("drill-head-mk03")

RECIPE{
    type = "recipe",
    name = "casting-equipment-chassi",
    categories = {"casting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "fluid", name = "molten-copper",    amount = 100},
        {type = "fluid", name = "molten-aluminium", amount = 100},
        {type = "fluid", name = "molten-tin",       amount = 100},
        {type = "item",  name = "sand-casting",     amount = 5},
    },
    results = {
        {type = "item", name = "equipment-chassi", amount = 20},
    },
    main_product = "equipment-chassi",
    subgroup = "py-rawores-casting",
    order = "ec",
}:add_unlock("casting-mk03")
