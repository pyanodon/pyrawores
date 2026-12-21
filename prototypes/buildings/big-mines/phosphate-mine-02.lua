RECIPE{
    type = "recipe",
    name = "phosphate-mine-02",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "phosphate-mine",        amount = 1},
        {type = "item", name = "electric-mining-drill", amount = 20},
        {type = "item", name = "stainless-steel",       amount = 50},
        {type = "item", name = "nexelit-plate",         amount = 50},
        {type = "item", name = "aramid",                amount = 40},
        {type = "item", name = "advanced-circuit",      amount = 30}, --add mo plates, vanadium
    },
    results = {
        {type = "item", name = "phosphate-mine-02", amount = 1},
    },
}:add_unlock("big-mines")

if mods.pyhightech then
    RECIPE("phosphate-mine-02"):add_ingredient_unsafe{type = "item", name = "graphene-roll", amount = 5}
end

ITEM{
    type = "item",
    name = "phosphate-mine-02",
    icon = "__pyraworesgraphics__/graphics/icons/mega-phosphate.png",
    icon_size = 32,
    flags = {},
    subgroup = "py-rawores-mines",
    order = "a",
    place_result = "phosphate-mine-02",
    stack_size = 10,
}

ENTITY{
    type = "mining-drill",
    name = "phosphate-mine-02",
    icon = "__pyraworesgraphics__/graphics/icons/mega-phosphate.png",
    icon_size = 32,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 1, result = "phosphate-mine-02"},
    fast_replaceable_group = "phosphate-mine-02",
    max_health = 600,
    resource_categories = {"phosphate-rock-02"},
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-6.3, -6.3}, {6.3, 6.3}},
    selection_box = {{-6.5, -6.5}, {6.5, 6.5}},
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
    vector_to_place_result = {0, -6.8},
    radius_visualisation_picture = {
        filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
        width = 12,
        height = 12,
    },
    circuit_connector = circuit_connector_definitions["phosphate-mine"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
    graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i1.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(-178, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i2.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(-114, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i3.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(-50, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i4.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(14, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i5.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(78, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i6.png",
                    width = 64,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(142, 6),
                    allow_reducing_frames = true,
                },
                {
                    filename = "__pyraworesgraphics__/graphics/entity/big-mines/phosphate-mine-02/i7.png",
                    width = 32,
                    height = 429,
                    line_length = 32,
                    frame_count = 100,
                    animation_speed = 0.2,
                    shift = util.by_pixel(190, 6),
                    allow_reducing_frames = true,
                },
            },
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyraworesgraphics__/sounds/tin-mine.ogg", volume = 0.9},
        idle_sound = {filename = "__pyraworesgraphics__/sounds/tin-mine.ogg", volume = 0.3},
    },
}
