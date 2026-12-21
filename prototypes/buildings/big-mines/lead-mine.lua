RECIPE{
    type = "recipe",
    name = "lead-mine",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "automated-factory-mk01", amount = 2},
        {type = "item", name = "electric-mining-drill",  amount = 20},
        {type = "item", name = "stainless-steel",        amount = 50},
        {type = "item", name = "nexelit-plate",          amount = 50},
        {type = "item", name = "lead-plate",             amount = 50},
        {type = "item", name = "advanced-circuit",       amount = 30}, --add mo plates, vanadium
    },
    results = {
        {type = "item", name = "lead-mine", amount = 1},
    },
}:add_unlock("big-mines")

if mods.pyhightech then
    RECIPE("lead-mine"):add_ingredient_unsafe{type = "item", name = "graphene-roll", amount = 5}
end

ITEM{
    type = "item",
    name = "lead-mine",
    icon = "__pyraworesgraphics__/graphics/icons/mega-lead.png",
    icon_size = 32,
    flags = {},
    subgroup = "py-rawores-mines",
    order = "a",
    place_result = "lead-mine",
    stack_size = 10,
}

ENTITY{
    type = "mining-drill",
    name = "lead-mine",
    icon = "__pyraworesgraphics__/graphics/icons/mega-lead.png",
    icon_size = 32,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 1, result = "lead-mine"},
    fast_replaceable_group = "lead-mine",
    max_health = 600,
    resource_categories = {"lead-rock"},
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-5.3, -5.3}, {5.3, 5.3}},
    selection_box = {{-5.5, -5.5}, {5.5, 5.5}},
    module_slots = 1,
    allowed_effects = {"consumption", "speed", "productivity"},
    mining_speed = 20,
    energy_source =
    {
        light_flicker =
        {
            minimum_intensity = 0,
            maximum_intensity = 0,
            light_intensity_to_size_coefficient = 0,
            color = {0, 0, 0},
        },
        type = "burner",
        fuel_categories = {"drill"},
        effectivity = 1,
        fuel_inventory_size = 1,
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "2500kW",
    resource_searching_radius = 0.49,
    vector_to_place_result = {0, -5.8},
    radius_visualisation_picture = {
        filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
        width = 12,
        height = 12,
    },
    circuit_connector = circuit_connector_definitions["lead-mine"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
    graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/lead-mine/h1.png",
                    width = 128,
                    height = 384,
                    line_length = 16,
                    frame_count = 70,
                    animation_speed = 0.2,
                    shift = util.by_pixel(-112, -10),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/lead-mine/h2.png",
                    width = 128,
                    height = 384,
                    line_length = 16,
                    frame_count = 70,
                    animation_speed = 0.2,
                    shift = util.by_pixel(16, -10),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/lead-mine/h3.png",
                    width = 101,
                    height = 384,
                    line_length = 16,
                    frame_count = 70,
                    animation_speed = 0.2,
                    shift = util.by_pixel(130, -10),
                    allow_reducing_frames = true,
                },
            },
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyraworesgraphics__/sounds/lead-mine.ogg", volume = 1.4},
        idle_sound = {filename = "__pyraworesgraphics__/sounds/lead-mine.ogg", volume = 0.3},
    },
}
