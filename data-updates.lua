local frep = require("__fdsl__.lib.recipe")

frep.add_ingredient("processing-unit", {type="item", name="silver-plate", amount=5})
frep.add_ingredient("flamethrower", {type="item", name="plasteel-plate", amount=5})
frep.add_ingredient("flamethrower", {type="item", name="carbon-fiber", amount=3})
frep.add_ingredient("flamethrower-turret", {type="item", name="plasteel-plate", amount=30})
frep.add_ingredient("flamethrower-turret", {type="item", name="carbon-fiber", amount=20})
frep.add_ingredient("construction-robot", {type="item", name="constructium", amount=2})
frep.replace_result("iron-plate", "iron-plate", "iron-ingot")
frep.replace_result("copper-plate", "copper-plate", "copper-ingot")
frep.replace_result("steel-plate", "steel-plate", "steel-ingot")
frep.replace_result("lithium-plate", "lithium-plate", "lithium-ingot")
frep.replace_ingredient("steel-plate", "iron-plate", "iron-ingot")
frep.replace_ingredient("engine-unit", "iron-gear-wheel", "modular-frame")
frep.replace_ingredient("accumulator", "battery", "wulfrum-battery")
frep.add_ingredient("electric-engine-unit", {type="item", name="magnetic-coil", amount=2})
frep.add_ingredient("electric-engine-unit-from-carbon", {type="item", name="magnetic-coil", amount=2})
frep.add_ingredient("assembling-machine-1", {type="item", name="modular-frame", amount=3})
frep.add_ingredient("rail-chain-signal", {type="item", name="computer", amount=1})
frep.add_ingredient("rail-signal", {type="item", name="computer", amount=1})
frep.add_ingredient("train-stop", {type="item", name="computer", amount=3})
frep.remove_ingredient("train-stop", "iron-plate")
frep.remove_ingredient("train-stop", "iron-stick")
frep.add_ingredient("train-stop", {type="item", name="modular-frame", amount=3})
data.raw.tile["water-wube"].fluid = "glitch"
data.raw.recipe["iron-stick"].enabled = true

local function assemblerpipepicturesfrozen()
  return mods["space-age"] and {
    north = {
      filename = "__space-age__/graphics/entity/frozen/assembling-machine/assembling-machine-pipe-N-frozen.png",
      priority = "extra-high",
      width = 71,
      height = 38,
      shift = util.by_pixel(2.25, 13.5),
      scale = 0.5
    },
    east = {
      filename = "__space-age__/graphics/entity/frozen/assembling-machine/assembling-machine-pipe-E-frozen.png",
      priority = "extra-high",
      width = 42,
      height = 76,
      shift = util.by_pixel(-24.5, 1),
      scale = 0.5
    },
    south = {
      filename = "__space-age__/graphics/entity/frozen/assembling-machine/assembling-machine-pipe-S-frozen.png",
      priority = "extra-high",
      width = 88,
      height = 61,
      shift = util.by_pixel(0, -31.25),
      scale = 0.5
    },
    west = {
      filename = "__space-age__/graphics/entity/frozen/assembling-machine/assembling-machine-pipe-W-frozen.png",
      priority = "extra-high",
      width = 39,
      height = 73,
      shift = util.by_pixel(25.75, 1.25),
      scale = 0.5
    }
  } or nil
end
data.raw["assembling-machine"]["brick-kiln"].fluid_boxes = {
    {
        production_type = "output",
        pipe_picture = assembler3pipepictures(),
        pipe_picture_frozen = assemblerpipepicturesfrozen(),
        pipe_covers = pipecoverspictures(),
        always_draw_covers = false,
        volume = 100,
        pipe_connections = {{flow_direction="output", direction=defines.direction.north, position={0.5, -0.5}}}
    }
}
data.raw["assembling-machine"]["brick-kiln"].fluid_boxes_off_when_no_fluid_recipe = true
if settings.startup["alloy-smelting-coke"].value then
	frep.add_result("coke-from-charcoal", {type="fluid", name="wood-creosote", amount=15})
	data.raw.recipe["coke-from-charcoal"].subgroup = "raw-material"
    data.raw.recipe["coke-from-charcoal"].order = "b[chemistry]-A[coke]"
	frep.add_result("coke", {type="fluid", name="coal-creosote", amount=15})
	data.raw.recipe["coke"].icon = "__alloy-smelting__/graphics/icons/coke.png"
	data.raw.recipe["coke"].subgroup = "raw-material"
    data.raw.recipe["coke"].order = "b[chemistry]-A[coke]"
end
require("prototypes.recipe-updates")
for name, value in pairs(data.raw["lab"]) do
	table.insert(data.raw["lab"][name].inputs, "minecraft-science-pack")
    table.insert(data.raw["lab"][name].inputs, "electromagnetic-matrix")
	table.insert(data.raw["lab"][name].inputs, "energy-matrix")
	table.insert(data.raw["lab"][name].inputs, "structure-matrix")
	table.insert(data.raw["lab"][name].inputs, "information-matrix")
	table.insert(data.raw["lab"][name].inputs, "gravity-matrix")
	table.insert(data.raw["lab"][name].inputs, "universe-matrix")
end 