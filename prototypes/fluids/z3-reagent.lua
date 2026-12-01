RECIPE {
    type = "recipe",
    name = "z3-reagent",
    categories = {"methanol"},
    enabled = false,
    energy_required = 3,
    ingredients = {
        {type = "fluid", name = "sulfuric-acid",   amount = 100}, --pyht phosphorous acid
        {type = "fluid", name = "organic-solvent", amount = 100}, --pyht carbon-sulfide
        {type = "fluid", name = "methanol",        amount = 100},
    },
    results = {
        {type = "fluid", name = "z3-reagent", amount = 300},
    },
    subgroup = "py-rawores-fluids",
    order = "q-2"
}:add_unlock("additives")

if mods.pyhightech then
    RECIPE("z3-reagent"):replace_ingredient_unsafe("sulfuric-acid", {type = "fluid", name = "phosphorous-acid", amount = 100}):replace_ingredient_unsafe("organic-solvent", {type = "fluid", name = "carbon-sulfide", amount = 100})
end


FLUID {
    type = "fluid",
    name = "z3-reagent",
    icon = "__pyraworesgraphics__/graphics/icons/z3-reagent.png",
    icon_size = 32,
    default_temperature = 10, -- less than 15 = liquid / equal a 15 = gas
    base_color = {r = 0.784, g = 0.329, b = 0.670},
    flow_color = {r = 1, g = 1, b = 1},
    max_temperature = 100,
    gas_temperature = 15,
    subgroup = "py-rawores-fluids",
    order = "c"
}
