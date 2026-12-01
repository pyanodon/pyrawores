data.raw["autoplace-control"]["coal"] = nil

-- TECH CHANGES
TECHNOLOGY("uranium-processing"):hide().enabled = false
--data.raw.technology["uranium-processing"] = nil
TECHNOLOGY("kovarex-enrichment-process"):set_fields {enabled = false}:hide()
TECHNOLOGY("robotics"):remove_prereq("construction-robotics"):add_prereq("logistic-robotics")
TECHNOLOGY("construction-robotics"):remove_prereq("steel-processing")
TECHNOLOGY("fluid-handling"):remove_prereq("automation"):remove_prereq("steel-processing")
TECHNOLOGY("engine"):remove_pack("logistic-science-pack"):remove_prereq("logistic-science-pack")
TECHNOLOGY("heavy-armor"):remove_prereq("steel-processing")
TECHNOLOGY("solar-energy"):remove_prereq("logistic-science-pack")
TECHNOLOGY("advanced-circuit"):remove_prereq("fast-inserter"):remove_prereq("plastics")
TECHNOLOGY("automobilism"):remove_prereq("engine")
TECHNOLOGY("battery"):remove_prereq("sulfur-processing")
TECHNOLOGY("explosives"):remove_prereq("sulfur-processing")
TECHNOLOGY("nuclear-power"):remove_prereq("uranium-processing")
TECHNOLOGY("uranium-ammo"):remove_prereq("uranium-processing")
TECHNOLOGY("electric-energy-distribution-2"):remove_prereq("chemical-science-pack")
TECHNOLOGY("advanced-material-processing-2"):remove_prereq("chemical-science-pack")
TECHNOLOGY("logistics-2"):remove_prereq("niobium")
TECHNOLOGY("atomic-bomb"):add_pack("space-science-pack")
TECHNOLOGY("plastics"):remove_pack("logistic-science-pack")

-- RECIPE UNLOCKS
RECIPE("uranium-processing"):remove_unlock("uranium-processing"):hide()
RECIPE("nuclear-fuel"):remove_unlock("kovarex-enrichment-process"):add_unlock("uranium-mk04")
RECIPE("flying-robot-frame"):add_unlock("robotics"):unhide()
ITEM("flying-robot-frame"):unhide()
RECIPE("centrifuge"):remove_unlock("uranium-processing"):add_unlock("nuclear-fuel-reprocessing")

-- RECIPE CHANGES
RECIPE("atomic-bomb"):remove_ingredient("uranium-235"):add_ingredient {type = "item", name = "yellow-cake", amount = 5}
RECIPE("kovarex-enrichment-process"):set_fields {energy_required = 5}
RECIPE("electric-engine-unit"):remove_ingredient("copper-cable"):add_ingredient {type = "item", name = "copper-cable", amount = 150}:add_ingredient {type = "item", name = "aluminium-plate", amount = 10}:add_ingredient {type = "item", name = "bolts", amount = 20} --:remove_ingredient("engine-unit")
RECIPE("low-density-structure").categories = {"py-rawores-smelter"}
RECIPE("express-splitter"):add_ingredient {type = "item", name = "super-alloy", amount = 1}
RECIPE("express-underground-belt"):add_ingredient {type = "item", name = "super-alloy", amount = 1}
RECIPE("express-transport-belt"):add_ingredient {type = "item", name = "super-alloy", amount = 1}
RECIPE("nuclear-reactor"):add_ingredient {type = "item", name = "super-steel", amount = 100}
RECIPE("substation"):replace_ingredient("steel", "super-alloy")
RECIPE("low-density-structure"):replace_ingredient("niobium-plate", "super-steel"):remove_ingredient("steel-plate")
RECIPE("low-density-structure"):replace_category("crafting-with-fluid", "py-rawores-smelter")

-- ENTITY CHANGES
data.raw.reactor["nuclear-reactor"].use_fuel_glow_color = true
data.raw.reactor["nuclear-reactor"].working_light_picture = {
    filename = "__pyraworesgraphics__/graphics/entity/reactor/reactor-lights.png",
    blend_mode = "additive",
    draw_as_glow = true,
    width = 320,
    height = 320,
    scale = 0.5,
    shift = {-0.03125, -0.1875}
}

data.raw["assembling-machine"]["centrifuge"].crafting_speed = 4
data.raw["assembling-machine"]["centrifuge"].module_slots = 4

data.raw.resource["coal"].hidden = true
---@diagnostic disable-next-line: need-check-nil
data.raw.planet.nauvis.map_gen_settings.autoplace_controls["coal"] = nil
data.raw.planet.nauvis.map_gen_settings.autoplace_settings.entity.settings["coal"] = nil

if data.raw.resource["uranium-ore"] ~= nil then
    data.raw.resource["uranium-ore"].minable--[[@cast -?]].required_fluid = nil
    data.raw.resource["uranium-ore"].minable--[[@cast -?]].fluid_amount = nil
end

-- ITEM CHANGES
data.raw.item["uranium-fuel-cell"].fuel_glow_color = {0, 1, 0, 1}
data.raw.item["uranium-fuel-cell"].subgroup = "py-rawores-items"
data.raw.item["uranium-fuel-cell"].order = "cae"

-- OTHER

for _, preset in pairs(data.raw["map-gen-presets"]["default"]) do
    if preset and preset.basic_settings and preset.basic_settings.autoplace_controls and preset.basic_settings.autoplace_controls["coal"] then
        preset.basic_settings.autoplace_controls["coal"] = nil
    end
end

for _, rock in pairs(data.raw["simple-entity"]) do
    if rock.minable ~= nil and rock.minable.results ~= nil then
        for _, result in pairs(rock.minable.results) do
            if result.name == "coal" then
                result.name = "raw-coal"
            end
        end
    end
end
