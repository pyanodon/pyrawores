RECIPE {
    type = "recipe",
    name = "xylenol-1",
    categories = {"distilator"},
    enabled = false,
    energy_required = 6,
    ingredients = {
        {type = "fluid", name = "tar", amount = 100},
    },
    results = {
        {type = "fluid", name = "xylenol", amount = 5},
    },
    main_product = "xylenol",
    subgroup = "py-rawores-fluids",
    order = "q-1"
}:add_unlock("additives")

RECIPE {
    type = "recipe",
    name = "xylenol-2",
    categories = {"methanol"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "methanol",   amount = 100},
        {type = "item",  name = "iron-oxide", amount = 10},
        --pyht phenol
    },
    results = {
        {type = "fluid", name = "xylenol", amount = 100},
    },
    main_product = "xylenol",
    subgroup = "py-rawores-fluids",
    order = "q-1"
}:add_unlock("additives")

if mods.pyhightech then
    RECIPE("xylenol-2"):add_ingredient_unsafe {type = "item", name = "phenol", amount = 10}
end


FLUID {
    type = "fluid",
    name = "xylenol",
    icon = "__pyraworesgraphics__/graphics/icons/xylenol.png",
    icon_size = 32,
    default_temperature = 10, -- less than 15 = liquid / equal a 15 = gas
    base_color = {r = 0.082, g = 0.352, b = 0.125},
    flow_color = {r = 1, g = 1, b = 1},
    max_temperature = 100,
    gas_temperature = 15,
    subgroup = "py-rawores-fluids",
    order = "c"
}
