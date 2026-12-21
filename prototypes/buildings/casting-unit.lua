RECIPE{
    type = "recipe",
    name = "casting-unit-mk01",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "steam-engine", amount = 2},
        {type = "item", name = "steel-plate",  amount = 15},
        {type = "item", name = "copper-plate", amount = 20},
        {type = "item", name = "radar",        amount = 1}, --pyindustry local radar
        {type = "item", name = "lab",          amount = 1},
    },
    results = {
        {type = "item", name = "casting-unit-mk01", amount = 1},
    },
}:add_unlock("casting-mk01")

RECIPE{
    type = "recipe",
    name = "casting-unit-mk02",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "casting-unit-mk01", amount = 1},
        {type = "item", name = "duralumin",         amount = 15},
        {type = "item", name = "engine-unit",       amount = 15},
        {type = "item", name = "lead-plate",        amount = 10},
        {type = "item", name = "nexelit-plate",     amount = 15},
        {type = "item", name = "advanced-circuit",  amount = 10},
    },
    results = {
        {type = "item", name = "casting-unit-mk02", amount = 1},
    },
}:add_unlock("casting-mk02")

RECIPE{
    type = "recipe",
    name = "casting-unit-mk03",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "casting-unit-mk02",    amount = 1},
        {type = "item", name = "titanium-plate",       amount = 20},
        {type = "item", name = "stainless-steel",      amount = 20},
        {type = "item", name = "storage-tank",         amount = 1},
        {type = "item", name = "tin-plate",            amount = 20},
        {type = "item", name = "electric-engine-unit", amount = 10},
        {type = "item", name = "processing-unit",      amount = 10},
        {type = "item", name = "nbti-alloy",           amount = 20},
    },
    results = {
        {type = "item", name = "casting-unit-mk03", amount = 1},
    },
}:add_unlock("casting-mk03")

if mods.pyhightech then
    RECIPE("casting-unit-mk03"):add_ingredient_unsafe{type = "item", name = "heavy-fermion", amount = 20}:add_ingredient_unsafe{type = "item", name = "carbon-aerogel", amount = 20}:add_ingredient_unsafe{type = "item", name = "nems", amount = 5}
end

RECIPE{
    type = "recipe",
    name = "casting-unit-mk04",
    energy_required = 2,
    enabled = false,
    ingredients = {
        {type = "item", name = "casting-unit-mk03",     amount = 1},
        {type = "item", name = "concrete",              amount = 15},
        {type = "item", name = "super-steel",           amount = 30},
        {type = "item", name = "storage-tank",          amount = 1},
        {type = "item", name = "low-density-structure", amount = 10},
        {type = "item", name = "nbfe-alloy",            amount = 10},
        {type = "item", name = "super-alloy",           amount = 10},
        {type = "item", name = "boron-carbide",         amount = 30},
        {type = "item", name = "science-coating",       amount = 1},
        {type = "item", name = "control-unit",          amount = 5},
    },
    results = {
        {type = "item", name = "casting-unit-mk04", amount = 1},
    },
}:add_unlock("casting-mk04")

if mods.pyhightech then
    RECIPE("casting-unit-mk04"):replace_ingredient_unsafe("control-unit", "intelligent-unit"):add_ingredient_unsafe{type = "item", name = "superconductor-servomechanims", amount = 5}:add_ingredient_unsafe{type = "item", name = "parametric-oscilator", amount = 2}
end

for i = 1, 4 do
    local name = "casting-unit-mk0" .. i
    local icon = "__pyraworesgraphics__/graphics/icons/" .. name .. ".png"
    local icon_size = 32

    ITEM{
        type = "item",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {},
        subgroup = "py-rawores-buildings-mk0" .. i,
        order = "b",
        place_result = name,
        stack_size = 10,
    }

    ENTITY{
        type = "assembling-machine",
        name = name,
        icon = icon,
        icon_size = icon_size,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 1, result = name},
        fast_replaceable_group = "casting-unit",
        max_health = 400 * i,
        corpse = "medium-remnants",
        dying_explosion = "big-explosion",
        collision_box = {{-3.3, -3.3}, {3.3, 3.3}},
        selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
        use_mirroring = true,
        module_slots = i,
        allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
        crafting_categories = {"casting"},
        crafting_speed = i,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = {
                pollution = 0.06 * i,
            },
        },
        energy_usage = (350 * i) .. "kW",
        graphics_set = {
            working_visualisations = {
                {
                    fadeout = true,
                    constant_speed = true,
                    north_position = util.by_pixel(6.5, -5),
                    west_position = util.by_pixel(6.5, -5),
                    south_position = util.by_pixel(6.5, -5),
                    east_position = util.by_pixel(6.5, -5),
                    animation = {
                        layers = {
                            {
                                filename = "__pyraworesgraphics__/graphics/entity/casting-unit/on.png",
                                priority = "high",
                                frame_count = 30,
                                line_length = 6,
                                width = 237,
                                height = 234,
                                animation_speed = 0.5,
                                allow_reducing_frames = true,
                            },
                            {
                                filename = "__pyraworesgraphics__/graphics/entity/casting-unit/on-mask.png",
                                priority = "high",
                                frame_count = 30,
                                line_length = 6,
                                width = 237,
                                height = 234,
                                animation_speed = 0.5,
                                allow_reducing_frames = true,
                                tint = py.tints[i],
                            },
                        },
                    },
                },
            },
            animation = {
                layers = {
                    {
                        filename = "__pyraworesgraphics__/graphics/entity/casting-unit/off.png",
                        width = 238,
                        height = 234,
                        frame_count = 1,
                        shift = util.by_pixel(7, -5),
                    },
                    {
                        filename = "__pyraworesgraphics__/graphics/entity/casting-unit/off-mask.png",
                        width = 238,
                        height = 234,
                        frame_count = 1,
                        shift = util.by_pixel(7, -5),
                        tint = py.tints[i],
                    },
                },
            },
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        fluid_boxes = {
            --1
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0.0, -3.0}, direction = defines.direction.north}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {0.0, 3.0}, direction = defines.direction.south}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {3.0, 0.0}, direction = defines.direction.east}},
            },
            {
                production_type = "input",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "input", position = {3.0, 2.0}, direction = defines.direction.east}},
            },
            {
                production_type = "output",
                pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.0, -0.75}, nil, nil),
                pipe_covers = py.pipe_covers(false, true, true, true),
                volume = 100,
                pipe_connections = {{flow_direction = "output", position = {-3.0, 0.0}, direction = defines.direction.west}},
            },
        },
        impact_category = "metal",
        vector_to_place_result = {-3.8, -2.0},
        working_sound = {
            sound = {filename = "__pyraworesgraphics__/sounds/casting-unit.ogg", volume = 0.8},
        },
    }

    -- https://github.com/pyanodon/pycoalprocessing/commit/cf03a35fa5dec4c74a464d847b4e266394317726
    if not mods["pystellarexpedition"] then
        local legacy = table.deepcopy(data.raw["assembling-machine"][name])
        legacy.vector_to_place_result = nil
        legacy.name = name .. "-legacy"
        legacy.hidden = true
        legacy.localised_name = {"", {"entity-name." .. name}, " (Legacy)"}
        data:extend{legacy}
    end
end
