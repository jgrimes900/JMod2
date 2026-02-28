local item_sounds = require("__base__.prototypes.item_sounds")
local item_sounds2 = require("__space-age__.prototypes.item_sounds")
local item_sounds3 = require("__JMod2__.prototypes.item-sounds")
local sounds = require("__base__.prototypes.entity.sounds")

function firstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function add_wood(name)
	data:extend({
		{
			type = "item",
			name = name.."-wood",
			icon = "__JMod2__/icons/wood/"..name..".png",
			fuel_value = "2MJ",
			fuel_category = "chemical",
			subgroup = "raw-resource",
			order = "a[wood-"..name.."]",
			inventory_move_sound = item_sounds.wood_inventory_move,
			pick_sound = item_sounds.wood_inventory_pickup,
			drop_sound = item_sounds.wood_inventory_move,
			stack_size = 100,
			weight = 2 * kg,
			localised_name={"",firstToUpper(name)," ",{"item-name.wood"}}
		},
		{
			type = "item",
			name = name.."-lumber",
			icon = "__JMod2__/icons/wood/lumber/"..name..".png",
			pictures = {
				{size = 64, filename = "__JMod2__/icons/wood/lumber/"..name..".png", scale = 0.5},
				{size = 64, filename = "__JMod2__/icons/wood/lumber/"..name.."-1.png", scale = 0.5},
				{size = 64, filename = "__JMod2__/icons/wood/lumber/"..name.."-2.png", scale = 0.5},
			},
			subgroup = "intermediate-product",
			order = "A[basic-intermediates]-c[lumber-"..name.."]",
			inventory_move_sound = item_sounds.wood_inventory_move,
			pick_sound = item_sounds.wood_inventory_pickup,
			drop_sound = item_sounds.wood_inventory_move,
			stack_size = 100,
			random_tint_color = {1.0, 0.95, 0.9, 1.0},
			fuel_category = "chemical",
			fuel_value = "4MJ",
			localised_name={"",firstToUpper(name)," ",{"item-name.lumber"}}
		},
		{
			type = "recipe",
			name = name.."-lumber",
			category = "crafting-or-carpentry",
			allow_productivity = true,
			energy_required = 1,
			ingredients = {
				mods["expensive-mode"] and {type="item", name=name.."-wood", amount=4} or {type="item", name=name.."-wood", amount=2}
			},
			results = {{type="item", name=name.."-lumber", amount=1}},
		},
		{
			type = "recipe",
			name = "convert-"..name.."-wood",
			ingredients =
			{
				{type = "item", name = name.."-wood", amount = 1}
			},
			results = {
				{type = "item", name = "wood", amount = 1}
			},
			allow_productivity = false,
            allow_as_intermediate = false,
			energy_required = 0.1,
			localised_name={"","Convert ",firstToUpper(name)," ",{"item-name.wood"}," to ",{"item-name.wood"}}
		},
		{
			type = "recipe",
			name = "convert-"..name.."-lumber",
			ingredients =
			{
				{type = "item", name = name.."-lumber", amount = 1}
			},
			results = {
				{type = "item", name = "lumber", amount = 1}
			},
			allow_productivity = false,
            allow_as_intermediate = false,
			energy_required = 0.1,
			localised_name={"","Convert ",firstToUpper(name)," ",{"item-name.lumber"}," to ",{"item-name.lumber"}}
		},
	})
	
end
function add_apricorn(name, color)
	data:extend({
		{
			type = "item",
			name = name.."-apricorn",
			icons =
			{
				{icon = "__JMod2__/icons/media/pkmn/apricorn-c.png", tint=color,icon_size = 64},
				{icon = "__JMod2__/icons/media/pkmn/apricorn.png",icon_size = 64}
			},
			subgroup = "apricorn",
			order = "a["..name.."]",
			inventory_move_sound = item_sounds2.agriculture_inventory_move,
			pick_sound = item_sounds2.agriculture_inventory_pickup,
			drop_sound = item_sounds2.agriculture_inventory_move,
			stack_size = 50,
			weight = 500 * grams,
			spoil_ticks = 162000,
			spoil_result = "spoiled-apricorn",
			localised_name={"",firstToUpper(name)," apricorn"}
		},
		{
			type = "item",
			name = name.."-apricorn-half",
			icons =
			{
				{icon = "__JMod2__/icons/media/pkmn/apricorn-half-c.png", tint=color,icon_size = 64},
				{icon = "__JMod2__/icons/media/pkmn/apricorn-half.png",icon_size = 64}
			},
			subgroup = "apricorn",
			order = "b["..name.."]",
			inventory_move_sound = item_sounds2.agriculture_inventory_move,
			pick_sound = item_sounds2.agriculture_inventory_pickup,
			drop_sound = item_sounds2.agriculture_inventory_move,
			stack_size = 50,
			spoil_ticks = 162000/2,
			spoil_result = "spoilage",
			localised_name={"",firstToUpper(name)," apricorn shell"}
		},
		{
			type = "recipe",
			name = name.."-apricorn-half",
			category = "crafting-or-carpentry",
			icons =
			{
				{icon = "__JMod2__/icons/media/pkmn/apricorn-half-c.png", tint=color,icon_size = 64},
				{icon = "__JMod2__/icons/media/pkmn/apricorn-half.png",icon_size = 64}
			},
			subgroup = "apricorn",
			order = "b["..name.."]",
			allow_productivity = false,
			energy_required = 2.5,
			ingredients = {
				{type="item", name=name.."-apricorn", amount=1}
			},
			results = {
				{type="item", name=name.."-apricorn-half", amount=2},
				{type="item", name="apricorn-meat", amount=1}
			},
			localised_name={"",firstToUpper(name)," apricorn processing"}
		},
	})
end

data:extend({
	{
		type = "item",
		name = "quartz-crystal",
		icon = "__JMod2__/icons/media/satisfactory/quartz-crystal.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[quartz-crystal]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "glass",
		icon = "__JMod2__/icons/media/nms/glass.png",
		subgroup = "intermediate-product",
		order = "a[smelting]-b[glass]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "ai-limiter",
		icon = "__JMod2__/icons/media/satisfactory/ai-limiter.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[ai-limiter]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "crystal-oscillator",
		icon = "__JMod2__/icons/media/satisfactory/crystal-oscillator.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[crystal-oscillator]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "computer",
		icon = "__JMod2__/icons/media/satisfactory/computer.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[computer]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "resin",
		icon = "__JMod2__/icons/resin.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[resin]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "rubber",
		icon = "__JMod2__/icons/media/satisfactory/rubber.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[rubber]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "tire",
		icon = "__JMod2__/icons/tire.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[tire]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "copper-stick",
		icon = "__JMod2__/icons/sticks/copper-stick.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-b[copper-stick]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		weight = 0.5 * kg
	},
	{
		type = "item",
		name = "copper-gear-wheel",
		icon = "__JMod2__/icons/gears/copper-gear-wheel.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[copper-gear-wheel]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "iron-cable",
		icon = "__JMod2__/icons/iron-cable.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-c[iron-cable]",
		inventory_move_sound = item_sounds.wire_inventory_move,
		pick_sound = item_sounds.wire_inventory_pickup,
		drop_sound = item_sounds.wire_inventory_move,
		stack_size = 200,
		weight = 0.25 * kg,
		ingredient_to_weight_coefficient = 0.25,
		random_tint_color = item_tints.iron_rust
	},
	{
		type = "item",
		name = "inverted-circuit",
		icon = "__JMod2__/icons/inverted-circuit.png",
		subgroup = "intermediate-product",
		color_hint = { text = "1" },
		order = "b[circuits]-a[inverted-circuit]",
		inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 0.28
	},
	{
		type = "item",
		name = "thing",
		icon = "__JMod2__/icons/thing.png",
		subgroup = "intermediate-product",
		order = "a[smelting]-b[computer]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "super-computer",
		icon = "__JMod2__/icons/super-computer.png",
		subgroup = "production-machine",
		order = "e[super-computer]",
		inventory_move_sound = item_sounds.fluid_inventory_move,
		pick_sound = item_sounds.fluid_inventory_pickup,
		drop_sound = item_sounds.fluid_inventory_move,
		place_result = "super-computer",
		stack_size = 10
	},
	{
		type = "item",
		name = "hard-drive",
		icon = "__JMod2__/icons/part-electronic-storage.png",
		subgroup = "intermediate-product",
		order = "b[data]-a[hard-drive]",
		inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 0.5
	},
	{
		type = "item",
		name = "data",
		icon = "__JMod2__/icons/part-electronic-data.png",
		subgroup = "intermediate-product",
		order = "b[data]-a[data]",
		inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "iron-screw",
		icon = "__JMod2__/icons/media/satisfactory/screw-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/satisfactory/screw-1.png", scale = 0.5, mipmap_count = 4},
			{size = 64, filename = "__JMod2__/icons/media/satisfactory/screw-2.png", scale = 0.5, mipmap_count = 4},
			{size = 64, filename = "__JMod2__/icons/media/satisfactory/screw-3.png", scale = 0.5, mipmap_count = 4}
		},
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[iron-screw]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "bloodstone",
		icons =
		{
			{icon = "__JMod2__/icons/brick-c.png", tint={r=0.541,g=0.027,b=0.027,a=1}},
		},
		subgroup = "raw-material",
		order = "a[smelting]-b[blood1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 75
	},
	{
		type = "item",
		name = "bloodcrete",
		icon = "__JMod2__/icons/media/rim/bloodcrete.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[blood2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 75
	},
	{
		type = "item",
		name = "giant-blood",
		icon = "__JMod2__/icons/giant-blood-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/giant-blood-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/giant-blood-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/giant-blood-3.png", scale = 0.5}
		},
		subgroup = "intermediate-product",
		order = "a[smelting]-b[blood3]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 0.75
	},
	{
		type = "item",
		name = "rim-paste-grinder",
		icon = "__JMod2__/icons/media/rim/paste-grinder.png",
		subgroup = "production-machine",
		order = "e[rim-paste-grinder]",
		inventory_move_sound = item_sounds.fluid_inventory_move,
		pick_sound = item_sounds.fluid_inventory_pickup,
		drop_sound = item_sounds.fluid_inventory_move,
		place_result = "rim-paste-grinder",
		stack_size = 10
	},
	{
		type = "capsule",
		name = "rim-nutrient-paste-meal",
		icon = "__JMod2__/icons/media/rim/nutrient-paste-meal.png",
		subgroup = "raw-resource",
		capsule_action =
		{
			type = "use-on-self",
			attack_parameters =
			{
				type = "projectile",
				activation_type = "consume",
				ammo_category = "capsule",
				cooldown = 30,
				range = 0,
				ammo_type =
				{
					target_type = "position",
					action =
					{
						type = "direct",
						action_delivery =
						{
							type = "instant",
							target_effects =
							{
								{
									type = "damage",
									damage = {type = "physical", amount = -80},
									use_substitute = false
								},
								{
									type = "play-sound",
									sound = sounds.eat_fish
								}
							}
						}
					}
				}
			}
		},
		order = "h[rim-nutrient-paste-meal]",
		inventory_move_sound = item_sounds.raw_fish_inventory_move,
		pick_sound = item_sounds.raw_fish_inventory_pickup,
		drop_sound = item_sounds.raw_fish_inventory_move,
		stack_size = 100,
		weight = 1 * tons / 100 / 3,
		send_to_orbit_mode = "manual",
		spoil_ticks = 500000,
		spoil_result = "spoilage"
	},
	{
		type = "item",
		name = "nutroamine",
		icon = "__JMod2__/icons/media/rim/neutroamine.png",
		subgroup = "raw-material",
		order = "a[smelting]-c[neutroamine]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 75
	},
	{
		type = "item",
		name = "limestone-rock",
		icons =
		{
			{icon = "__JMod2__/icons/media/rim/rock-1.png", tint={r=0.62,g=0.6,b=0.529,a=1}},
		},
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/rim/rock-1.png", scale = 0.5, tint={r=0.62,g=0.6,b=0.529,a=1}},
			{size = 64, filename = "__JMod2__/icons/media/rim/rock-2.png", scale = 0.5, tint={r=0.62,g=0.6,b=0.529,a=1}},
			{size = 64, filename = "__JMod2__/icons/media/rim/rock-3.png", scale = 0.5, tint={r=0.62,g=0.6,b=0.529,a=1}}
		},
		subgroup = "raw-material",
		order = "b[stones]-a[limestone]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "plasteel-plate",
		icon = "__JMod2__/icons/plates/plasteel.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[plasteel-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "paldium-ore",
		icon = "__JMod2__/icons/media/palworld/paldium-ore.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[paldium-ore]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "dirt",
		icon = "__JMod2__/icons/dirt.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[dirt]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "clay",
		icon = "__JMod2__/icons/clay.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[clay]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "spark-plug",
		icon = "__JMod2__/icons/media/palworld/spark-plug.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/palworld/spark-plug.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/palworld/spark-plug-light.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[spark-plug]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "spark-cube",
		icon = "__JMod2__/icons/media/palworld/spark-cube.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/palworld/spark-cube.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/palworld/spark-cube-light.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[spark-cube]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		weight = 1 * tons / 100 / 2.5,
	},
	{
		type = "item",
		name = "intestine",
		icons =
		{
			{icon = "__JMod2__/icons/intestine-1.png"},
		},
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/intestine-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/intestine-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/intestine-3.png", scale = 0.5}
		},
		subgroup = "raw-material",
		order = "c[meat]-a[intestine]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1,
		random_tint_color = { 1.0, 0.785, 0.698, 1.0 }
	},
	{
		type = "item",
		name = "spice",
		icon = "__JMod2__/icons/media/spore/spice.png",
		icon_size = 128,
		subgroup = "raw-material",
		order = "b[spice]-a[spice0]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		weight = 500 * grams
	},
	{
		type = "item",
		name = "red-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.71,g=0.188,b=0.0,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "yellow-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.804,g=0.725,b=0.286,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "blue-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.384,g=0.58,b=0.965,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice3]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "green-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.325,g=0.769,b=0.557,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice4]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "pink-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.933,g=0.49,b=0.741,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice5]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "purple-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/powder.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/powder-c.png", tint={r=0.647,g=0.302,b=0.78,a=1},icon_size = 128}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice6]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "white-spice",
		icons =
		{
			{icon = "__JMod2__/icons/media/spore/white-spice.png",icon_size = 45}
		},
		subgroup = "raw-material",
		order = "b[spice]-a[spice7]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "anesthetic",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/gas.png",icon_size = 137},
			{icon = "__JMod2__/icons/media/big-pharma/gas-c.png", tint={r=0.384,g=0.58,b=0.965,a=1},icon_size = 137}
		},
		subgroup = "raw-material",
		order = "b[gas]-a[gas1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "modular-frame",
		icon = "__JMod2__/icons/media/satisfactory/modular-frame.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[modular-frame]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "heavy-modular-frame",
		icon = "__JMod2__/icons/media/satisfactory/heavy-modular-frame.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[modular-frame-2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "raw-rice",
		icon = "__JMod2__/icons/media/rim/rice.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[raw-rice]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "cooked-rice",
		icon = "__JMod2__/icons/media/rim/rice-2.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[cooked-rice]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "x-attack",
		icons =
		{
			{icon = "__JMod2__/icons/media/pkmn/x-med-c.png", tint={r=0.871,g=0.506,b=0.463,a=1},icon_size = 160},
			{icon = "__JMod2__/icons/media/pkmn/x-med.png",icon_size = 160}
		},
		subgroup = "raw-material",
		order = "x[med]-a[attack]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "x-sleep",
		icons =
		{
			{icon = "__JMod2__/icons/media/pkmn/x-med-c.png", tint={r=0.384,g=0.58,b=0.965,a=1},icon_size = 160},
			{icon = "__JMod2__/icons/media/pkmn/x-med.png",icon_size = 160}
		},
		subgroup = "raw-material",
		order = "x[med]-a[sleep]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "goodra",
		icon = "__JMod2__/icons/media/pkmn/goodra.png",
		icon_size = 32,
		subgroup = "production-machine",
		order = "e[goodra]",
		inventory_move_sound = item_sounds.fluid_inventory_move,
		pick_sound = item_sounds.fluid_inventory_pickup,
		drop_sound = item_sounds.fluid_inventory_move,
		place_result = "goodra",
		stack_size = 10
	},
	{
		type = "item",
		name = "fox",
		icon = "__JMod2__/icons/fox.png",
		icon_size = 600,
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[fox]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 10,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "goodra-pellet",
		icons =
		{
			{icon = "__JMod2__/icons/goodra-pellet-1.png"},
		},
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/goodra-pellet-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/goodra-pellet-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/goodra-pellet-3.png", scale = 0.5}
		},
		subgroup = "raw-material",
		order = "c[meat]-a[pellet]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "bone",
		icons =
		{
			{icon = "__JMod2__/icons/bone-1.png"},
		},
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/bone-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/bone-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/bone-3.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/bone-4.png", scale = 0.5}
		},
		subgroup = "raw-material",
		order = "c[meat]-a[bone]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 75,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "gift",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/gift.png",
		subgroup = "ficsmas",
		order = "a[gift]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "tree-branch",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/tree-branch.png",
		subgroup = "ficsmas",
		order = "b[tree-branch]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 500,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "candy-cane",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/candy-cane.png",
		subgroup = "ficsmas",
		order = "b[candy-cane]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "bow",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/bow.png",
		subgroup = "ficsmas",
		order = "b[bow]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "red-ornament",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/red-ornament.png",
		subgroup = "ficsmas",
		order = "c[ornament-1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 500,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "blue-ornament",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/blue-ornament.png",
		subgroup = "ficsmas",
		order = "c[ornament-2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 500,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "copper-ornament",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/copper-ornament.png",
		subgroup = "ficsmas",
		order = "c[ornament-3]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "iron-ornament",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/iron-ornament.png",
		subgroup = "ficsmas",
		order = "c[ornament-4]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "ornament-bundle",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/ornament-bundle.png",
		subgroup = "ficsmas",
		order = "c[ornament-5]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "actual-snow",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/actual-snow.png",
		subgroup = "ficsmas",
		order = "b[snow]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 500,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "wreath",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/wreath.png",
		subgroup = "ficsmas",
		order = "b[wreath]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "decoration",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/decoration.png",
		subgroup = "ficsmas",
		order = "d[decoration]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "wonder-star",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/wonder-star.png",
		subgroup = "ficsmas",
		order = "d[wonder-star]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "snowball",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/snowball.png",
		subgroup = "ficsmas",
		order = "d[snowball]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "ammo",
		name = "fancy-firework",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/fancy-fireworks.png",
		ammo_category = "rocket",
		ammo_type =
		{
			action =
			{
				type = "direct",
				action_delivery =
				{
					type = "projectile",
					projectile = "rocket",
					starting_speed = 0.1,
					source_effects =
					{
						type = "create-entity",
						entity_name = "explosion-hit"
					}
				}
			}
		},
		subgroup = "ammo",
		order = "d[rocket-launcher]-b[fancy]",
		inventory_move_sound = item_sounds.ammo_large_inventory_move,
		pick_sound = item_sounds.ammo_large_inventory_pickup,
		drop_sound = item_sounds.ammo_large_inventory_move,
		stack_size = 100,
		weight = 25*kg
	},
	{
		type = "ammo",
		name = "sparkly-firework",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/sparkly-fireworks.png",
		ammo_category = "rocket",
		ammo_type =
		{
			action =
			{
				type = "direct",
				action_delivery =
				{
					type = "projectile",
					projectile = "rocket",
					starting_speed = 0.1,
					source_effects =
					{
						type = "create-entity",
						entity_name = "explosion-hit"
					}
				}
			}
		},
		subgroup = "ammo",
		order = "d[rocket-launcher]-b[sparkly]",
		inventory_move_sound = item_sounds.ammo_large_inventory_move,
		pick_sound = item_sounds.ammo_large_inventory_pickup,
		drop_sound = item_sounds.ammo_large_inventory_move,
		stack_size = 100,
		weight = 25*kg
	},
	{
		type = "ammo",
		name = "sweet-firework",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/sweet-fireworks.png",
		ammo_category = "rocket",
		ammo_type =
		{
			action =
			{
				type = "direct",
				action_delivery =
				{
					type = "projectile",
					projectile = "rocket",
					starting_speed = 0.1,
					source_effects =
					{
						type = "create-entity",
						entity_name = "explosion-hit"
					}
				}
			}
		},
		subgroup = "ammo",
		order = "d[rocket-launcher]-b[sweet]",
		inventory_move_sound = item_sounds.ammo_large_inventory_move,
		pick_sound = item_sounds.ammo_large_inventory_pickup,
		drop_sound = item_sounds.ammo_large_inventory_move,
		stack_size = 100,
		weight = 25*kg
	},
	{
		type = "item",
		name = "constructium",
		icon = "__JMod2__/icons/ingots/constructium-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/ingots/constructium-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/ingots/constructium-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/ingots/constructium-3.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/ingots/constructium-4.png", scale = 0.5}
		},
		subgroup = "intermediate-product",
		order = "x[ingots]-a[constructium]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "energetic-graphite",
		icon = "__JMod2__/icons/media/dsp/energetic-graphite.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[energetic-graphite]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		fuel_category = "chemical",
		fuel_value = "10MJ",
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "tool",
		name = "electromagnetic-matrix",
		icon = "__JMod2__/icons/media/dsp/electromagnetic-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/electromagnetic-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-a[electromagnetic-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "tool",
		name = "energy-matrix",
		icon = "__JMod2__/icons/media/dsp/energy-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/energy-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-b[energy-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "tool",
		name = "structure-matrix",
		icon = "__JMod2__/icons/media/dsp/structure-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/structure-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-c[structure-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "tool",
		name = "information-matrix",
		icon = "__JMod2__/icons/media/dsp/information-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/information-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-d[information-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "tool",
		name = "gravity-matrix",
		icon = "__JMod2__/icons/media/dsp/gravity-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/gravity-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-e[gravity-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "tool",
		name = "universe-matrix",
		icon = "__JMod2__/icons/media/dsp/universe-matrix.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/dsp/universe-matrix.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/dsp/matrix-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[dsp]-f[universe-matrix]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
		random_tint_color = item_tints.bluish_science
	},
	{
		type = "item",
		name = "polymer",
		icon = "__JMod2__/icons/plates/polymer.png",
		subgroup = "raw-material",
		order = "b[chemistry]-b[polymer]",
		inventory_move_sound = item_sounds.plastic_inventory_move,
		pick_sound = item_sounds.plastic_inventory_pickup,
		drop_sound = item_sounds.plastic_inventory_move,
		stack_size = 100,
		weight = 500 * grams,
		random_tint_color = item_tints.plastic
	},
	{
		type = "item",
		name = "ore",
		icon = "__JMod2__/icons/media/palworld/ore-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/palworld/ore-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/palworld/ore-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/palworld/ore-3.png", scale = 0.5},
		},
		subgroup = "raw-resource",
		color_hint = { text = "?" },
		order = "e[ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "ingot",
		icon = "__JMod2__/icons/ingots/metal.png",
		subgroup = "raw-material",
		color_hint = { text = "?" },
		order = "a[smelting]-a[ingot]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "refined-ingot",
		icon = "__JMod2__/icons/ingots/refined-metal.png",
		subgroup = "raw-material",
		color_hint = { text = "?" },
		order = "a[smelting]-a[refined-ingot]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "pal-metal-ingot",
		icon = "__JMod2__/icons/ingots/pal-metal.png",
		subgroup = "raw-material",
		color_hint = { text = "?" },
		order = "a[smelting]-a[pal-metal-ingot]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "magnet",
		icon = "__JMod2__/icons/media/dsp/magnet.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[magnet]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "magnetic-coil",
		icon = "__JMod2__/icons/media/dsp/magnetic-coil.png",
		subgroup = "intermediate-product",
		order = "a[smelting]-a[magnetic-coil]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "organic-crystal",
		icon = "__JMod2__/icons/media/dsp/organic-crystal.png",
		subgroup = "raw-material",
		order = "b[chemistry]-b[organic-crystal]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "titanium-crystal",
		icon = "__JMod2__/icons/media/dsp/titanium-crystal.png",
		subgroup = "raw-material",
		order = "b[chemistry]-b[titanium-crystal]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "silicon",
		icon = "__JMod2__/icons/media/dsp/silicon-ore.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/dsp/silicon-ore.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/dsp/silicon-ore-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/dsp/silicon-ore-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/dsp/silicon-ore-3.png", scale = 0.5},
		},
		subgroup = "raw-resource",
		color_hint = { text = "Si" },
		order = "e[silicon-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "silicon-plate",
		icon = "__JMod2__/icons/plates/silicon.png",
		subgroup = "raw-material",
		color_hint = { text = "Si" },
		order = "a[smelting]-a[silicon-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
        type = "item",
        name = "silicon-cell",
        --icon = "__planet-muluna__/graphics/icons/silicon-cell.png",
		icon = "__JMod2__/icons/plates/silicon.png", --TODO: make custom graphic
        subgroup = "intermediate-product",
        order = "eee",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
        pick_sound = item_sounds.metal_small_inventory_pickup,
        drop_sound = item_sounds.metal_small_inventory_move,
      --default_import_location = "muluna",
        stack_size = 50,
        weight = 20*kg,
    },
	{
		type = "item",
		name = "silicon-crystal",
		icon = "__JMod2__/icons/media/dsp/crystal-silicon.png",
		subgroup = "raw-material",
		color_hint = { text = "Si" },
		order = "a[smelting]-a[silicon-crystal]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "carbon-nanotube",
		icon = "__JMod2__/icons/media/nms/carbon-nanotubes.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/nms/carbon-nanotubes.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/carbon-nanotubes-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/carbon-nanotubes-2.png", scale = 0.5},
		},
		subgroup = "intermediate-product",
		order = "b[chemistry]-b[carbon-nanotube]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "fiber-optic-cable",
		icon = "__JMod2__/icons/missing.png", --TODO: make custom graphic
		subgroup = "intermediate-product",
		order = "a[smelting]-a[fiber-optic-cable]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "graphene",
		icon = "__JMod2__/icons/media/dsp/graphene.png",
		subgroup = "intermediate-product",
		order = "b[chemistry]-b[graphene]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "apricorn-meat",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/balls.png",icon_size = 128},
			{icon = "__JMod2__/icons/media/big-pharma/balls-c.png",tint={r=1,g=0.954,b=0.828,a=1},icon_size = 128}
		},
		subgroup = "apricorn",
		order = "c[meat]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50,
		spoil_ticks = 162000/4,
		spoil_result = "spoilage"
	},
	{
		type = "item",
		name = "spoiled-apricorn",
		icons =
		{
			{icon = "__JMod2__/icons/media/pkmn/spoiled-apricorn.png",icon_size = 64}
		},
		subgroup = "apricorn",
		order = "b[spoiled]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50,
		weight = 500 * grams,
		spoil_ticks = 162000,
		spoil_result = "spoilage"
	},
	{
		type = "item",
		name = "candy-wood",
		icon = "__JMod2__/icons/wood/rim-candy.png",
		subgroup = "ficsmas",
		order = "b[candy-wood]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		stack_size = 100,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "ender-pearl",
		icon = "__JMod2__/icons/media/minecraft/ender-pearl.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[ender-pearl]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "eye-of-ender",
		icon = "__JMod2__/icons/media/minecraft/eye-of-ender.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[ender-pearl-2]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "charged-eye",
		icon = "__JMod2__/icons/media/minecraft/charged-eye.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/minecraft/charged-eye.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/minecraft/charged-eye-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[ender-pearl-3]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "sand",
		icon = "__JMod2__/icons/media/minecraft/sand.png",
		subgroup = "raw-material",
		order = "a[sands]-b[sand]",
		inventory_move_sound = item_sounds3.mc_sand_inventory_move,
		pick_sound = item_sounds3.mc_sand_inventory_pickup,
		drop_sound = item_sounds3.mc_sand_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "red-sand",
		icon = "__JMod2__/icons/media/minecraft/red-sand.png",
		subgroup = "raw-material",
		order = "a[sands]-b[red-sand]",
		inventory_move_sound = item_sounds3.mc_sand_inventory_move,
		pick_sound = item_sounds3.mc_sand_inventory_pickup,
		drop_sound = item_sounds3.mc_sand_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "soul-sand",
		icon = "__JMod2__/icons/media/minecraft/soul-sand.png",
		subgroup = "raw-material",
		order = "a[sands]-b[soul-sand]",
		inventory_move_sound = item_sounds3.mc_sand_inventory_move,
		pick_sound = item_sounds3.mc_sand_inventory_pickup,
		drop_sound = item_sounds3.mc_sand_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "gravel",
		icon = "__JMod2__/icons/media/minecraft/gravel.png",
		subgroup = "raw-material",
		order = "a[sands]-a[gravel]",
		inventory_move_sound = item_sounds3.mc_gravel_inventory_move,
		pick_sound = item_sounds3.mc_gravel_inventory_pickup,
		drop_sound = item_sounds3.mc_gravel_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "crushed-netherrack",
		icon = "__JMod2__/icons/media/minecraft/crushed-netherrack.png",
		subgroup = "raw-material",
		order = "a[sands]-a[gravel]",
		inventory_move_sound = item_sounds3.mc_gravel_inventory_move,
		pick_sound = item_sounds3.mc_gravel_inventory_pickup,
		drop_sound = item_sounds3.mc_gravel_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "crystalizer",
		icon = "__JMod2__/icons/media/minecraft/crystalizer.png",
		subgroup = "production-machine",
		order = "e[crystalizer]",
		inventory_move_sound = item_sounds.fluid_inventory_move,
		pick_sound = item_sounds.fluid_inventory_pickup,
		drop_sound = item_sounds.fluid_inventory_move,
		place_result = "crystalizer",
		stack_size = 10
	},
	{
		type = "item",
		name = "semenite",
		icon = "__JMod2__/icons/semenite.png",
		subgroup = "raw-material",
		order = "a[smelting]-b[semenite]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "offwhite-lense",
		icon = "__JMod2__/icons/lense-offwhite.png",
		subgroup = "raw-material",
		order = "a[lenses]-b[offwhite]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "nether-star",
		icon = "__JMod2__/icons/media/minecraft/nether-star-1.png",
		pictures =
		{
			{filename = "__JMod2__/icons/media/minecraft/nether-star-1.png", size = 64, scale = 0.5},
			{filename = "__JMod2__/icons/media/minecraft/nether-star-2.png", size = 64, scale = 0.5},
			{filename = "__JMod2__/icons/media/minecraft/nether-star-3.png", size = 64, scale = 0.5}
		},
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[nether-star]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "iron-ingot",
		icon = "__JMod2__/icons/ingots/iron.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[iron]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "copper-ingot",
		icon = "__JMod2__/icons/ingots/copper.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[copper]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "steel-ingot",
		icon = "__JMod2__/icons/ingots/steel.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[steel]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "lithium-ingot",
		icon = "__JMod2__/icons/ingots/lithium.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[lithium]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "press",
		icon = "__JMod2__/icons/media/minecraft/press.png",
		subgroup = "production-machine",
		order = "e[press]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		place_result = "press",
		stack_size = 10
	},
	{
		type = "item",
		name = "waterwheel",
		icon = "__JMod2__/icons/missing.png", --TODO: make custom graphic
		subgroup = "energy",
		order = "b[steam-power]-c[waterwheel]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		place_result = "waterwheel",
		stack_size = 10
	},
	{
		type = "item",
		name = "stone-shaft",
		icon = "__JMod2__/icons/media/minecraft/stone-shaft.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[stone-shaft]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "stone-casing",
		icon = "__JMod2__/icons/media/minecraft/stone-casing.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-d[stone-casing]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "iron-cube",
		icon = "__JMod2__/icons/cubes/iron.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-e[iron-cube]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "treated-lumber",
		icons = 
		{
			{icon = "__wood-base-assets__/graphics/icons/lumber.png", tint={r=0.716,g=0.559,b=0.452,a=1}, icon_size = 64},
		},
		pictures = {
			{size = 64, filename = "__wood-base-assets__/graphics/icons/lumber.png", tint={r=0.716,g=0.559,b=0.452,a=1},   scale = 0.5, mipmap_count = 4},
			{size = 64, filename = "__wood-base-assets__/graphics/icons/lumber-1.png", tint={r=0.716,g=0.559,b=0.452,a=1}, scale = 0.5, mipmap_count = 4},
			{size = 64, filename = "__wood-base-assets__/graphics/icons/lumber-2.png", tint={r=0.716,g=0.559,b=0.452,a=1}, scale = 0.5, mipmap_count = 4},
		},
		subgroup = "intermediate-product",
		order = "A[basic-intermediates]-c[lumber]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		stack_size = 100,
		random_tint_color = {1.0, 0.95, 0.9, 1.0},
		fuel_category = "chemical",
		fuel_value = "4MJ"
    },
	{
		type = "item",
		name = "coated-cable",
		icon = "__JMod2__/icons/media/satisfactory/cable.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-c[coated-cable]",
		inventory_move_sound = item_sounds.wire_inventory_move,
		pick_sound = item_sounds.wire_inventory_pickup,
		drop_sound = item_sounds.wire_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 0.25,
		random_tint_color = item_tints.iron_rust
	},
	{
		type = "module",
		name = "gearshift",
		icon = "__JMod2__/icons/media/minecraft/gearshift.png",
		subgroup = "module",
		color_hint = { text = "S" },
		category = "spin-speed",
		tier = 1,
		order = "d[speed]-a[spin-speed]",
		inventory_move_sound = item_sounds.module_inventory_move,
		pick_sound = item_sounds.module_inventory_pickup,
		drop_sound = item_sounds.module_inventory_move,
		stack_size = 50,
		weight = 20 * kg,
		effect = { speed = 1.0 }
	},
	{
		type = "item",
		name = "redstone-dust",
		icon = "__JMod2__/icons/media/minecraft/redstone.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-c[redstone-dust]",
		inventory_move_sound = item_sounds3.mc_sand_inventory_move,
		pick_sound = item_sounds3.mc_sand_inventory_pickup,
		drop_sound = item_sounds3.mc_sand_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 0.75,
		random_tint_color = item_tints.iron_rust
	},
	{
		type = "item",
		name = "oil-refinery-invert",
		icon = "__base__/graphics/icons/oil-refinery.png",
		subgroup = "production-machine",
		order = "d[refinery-invert]",
		inventory_move_sound = item_sounds.fluid_inventory_move,
		pick_sound = item_sounds.fluid_inventory_pickup,
		drop_sound = item_sounds.fluid_inventory_move,
		place_result = "oil-refinery-invert",
		stack_size = 10
	},
	{
		type = "item",
		name = "runaway-mould",
		icon = "__JMod2__/icons/media/nms/runaway-mould.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[runaway-mould]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "nanite-cluster",
		icon = "__JMod2__/icons/media/nms/nanite-cluster.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[nanite-cluster]",
		inventory_move_sound = item_sounds.rocket_control_inventory_move,
		pick_sound = item_sounds.rocket_control_inventory_pickup,
		drop_sound = item_sounds.rocket_control_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "slimeball",
		icon = "__JMod2__/icons/media/minecraft/slimeball.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[slimeball]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "radiant-shard",
		icon = "__JMod2__/icons/media/nms/radiant-shard-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/nms/radiant-shard-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/radiant-shard-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/radiant-shard-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[radiant-shard]",
		inventory_move_sound = item_sounds2.ice_inventory_move,
		pick_sound = item_sounds2.ice_inventory_pickup,
		drop_sound = item_sounds2.ice_inventory_move,
		stack_size = 200,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "scan-harmoniser",
		icon = "__JMod2__/icons/media/nms/scan-mod.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[scan-harmoniser]",
		inventory_move_sound = item_sounds.rocket_control_inventory_move,
		pick_sound = item_sounds.rocket_control_inventory_pickup,
		drop_sound = item_sounds.rocket_control_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "gravitino-ball",
		icon = "__JMod2__/icons/media/nms/gravitino-ball.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/nms/gravitino-ball.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/nms/gravitino-ball-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[gravitino-ball]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 10
	},
	{
		type = "item",
		name = "energy-core",
		icon = "__JMod2__/icons/media/terraria/energy-core.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/terraria/energy-core.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/terraria/energy-core-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[energy-core]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "wulfrum-scrap",
		icon = "__JMod2__/icons/media/terraria/wulfrum-scrap.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-scrap.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-scrap-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-scrap-2.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[wulfrum-scrap]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "wulfrum-battery",
		icon = "__JMod2__/icons/media/terraria/wulfrum-battery.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-battery.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-battery-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-battery-3.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/wulfrum-battery-4.png", scale = 0.5}
		},
		subgroup = "intermediate-product",
		order = "d[wulfrum-battery]",
		inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "small-slimeball",
		icon = "__JMod2__/icons/media/minecraft/small-slimeball.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[slimeball-small]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 250
	},
	{
		type = "item",
		name = "gold-ore",
		icon = "__JMod2__/icons/media/satisfactory/gold-ore.png",
		subgroup = "raw-resource",
		color_hint = { text = "Au" },
		order = "e[gold-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "gold-ingot",
		icon = "__JMod2__/icons/ingots/gold.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[gold]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "gold-plate",
		icon = "__JMod2__/icons/plates/gold.png",
		subgroup = "raw-material",
		color_hint = { text = "Au" },
		order = "a[smelting]-a[gold-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "copper-coin",
		icon = "__JMod2__/icons/media/tomodachi-life/copper-coin.png",
		subgroup = "raw-material",
		order = "a[coins]-a[coin-1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "iron-coin",
		icon = "__JMod2__/icons/media/tomodachi-life/iron-coin.png",
		subgroup = "raw-material",
		order = "a[coins]-a[coin-2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "gold-coin",
		icon = "__JMod2__/icons/media/tomodachi-life/gold-coin.png",
		subgroup = "raw-material",
		order = "a[coins]-a[coin-3]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "uranium-coin",
		icon = "__JMod2__/icons/media/tomodachi-life/uranium-coin.png",
		subgroup = "raw-material",
		order = "a[coins]-a[coin-4]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 1000
	},
	{
		type = "item",
		name = "clay-brick",
		icon = "__JMod2__/icons/clay-brick.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[clay-brick]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "rare-candy",
		icon = "__JMod2__/icons/media/pkmn/rare-candy.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[rare-candy]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "explosive-fish",
		icon = "__JMod2__/icons/media/terraria/explosive-fish.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[explosive-fish]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "fallen-star",
		icon = "__JMod2__/icons/media/terraria/star.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/terraria/star.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/terraria/star-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[fallen-star]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "mana-star",
		icon = "__JMod2__/icons/media/terraria/mana-star.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/terraria/mana-star.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/terraria/star-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[mana-star]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "bottled-water",
		icons = {
			{icon = "__JMod2__/icons/media/terraria/bottle-c.png", tint={r=0.094,g=0.565,b=0.647,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle-c-overlay.png", tint={r=0.655,g=0.957,b=1,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle.png"}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[bottle-water]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "bottle",
		icon = "__JMod2__/icons/media/terraria/bottle.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[bottle-water]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "bottled-star",
		icon = "__JMod2__/icons/media/terraria/bottled-star.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/terraria/bottled-star.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/terraria/bottled-star-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[bottle-star]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "amber",
		icon = "__JMod2__/icons/media/terraria/gem-amber-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amber-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amber-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amber-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-amber]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "amethyst",
		icon = "__JMod2__/icons/media/terraria/gem-amethyst-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amethyst-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amethyst-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-amethyst-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-amethyst]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "diamond",
		icon = "__JMod2__/icons/media/terraria/gem-diamond-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-diamond-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-diamond-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-diamond-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-diamond]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "emerald",
		icon = "__JMod2__/icons/media/terraria/gem-emerald-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-emerald-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-emerald-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-emerald-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-emerald]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "ruby",
		icon = "__JMod2__/icons/media/terraria/gem-ruby-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-ruby-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-ruby-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-ruby-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-ruby]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "sapphire",
		icon = "__JMod2__/icons/media/terraria/gem-sapphire-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-sapphire-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-sapphire-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-sapphire-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-sapphire]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "topaz",
		icon = "__JMod2__/icons/media/terraria/gem-topaz-2.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-topaz-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-topaz-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/terraria/gem-topaz-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[gem-topaz]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1.5 * kg
	},
	{
		type = "item",
		name = "silver-ore",
		icon = "__JMod2__/icons/media/terraria/silver-ore.png",
		subgroup = "raw-resource",
		color_hint = { text = "Ag" },
		order = "d[silver-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "platinum-ore",
		icon = "__JMod2__/icons/media/terraria/platinum-ore.png",
		subgroup = "raw-resource",
		color_hint = { text = "Pt" },
		order = "d[platinum-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "lead-ore",
		icon = "__JMod2__/icons/media/terraria/lead-ore.png",
		subgroup = "raw-resource",
		color_hint = { text = "Pb" },
		order = "d[lead-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "tin-ore",
		icon = "__JMod2__/icons/media/terraria/tin-ore.png",
		subgroup = "raw-resource",
		color_hint = { text = "Sn" },
		order = "d[tin-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "meteorite-ore",
		icon = "__JMod2__/icons/media/terraria/meteorite-ore.png",
		subgroup = "raw-resource",
		order = "d[meteorite-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "crimtane-ore",
		icon = "__JMod2__/icons/media/terraria/crimtane-ore.png",
		subgroup = "raw-resource",
		order = "d[crimtane-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "demonite-ore",
		icon = "__JMod2__/icons/media/terraria/demonite-ore.png",
		subgroup = "raw-resource",
		order = "d[demonite-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "hellstone-ore",
		icon = "__JMod2__/icons/media/terraria/hellstone-ore.png",
		subgroup = "raw-resource",
		order = "d[hellstone-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "silver-ingot",
		icon = "__JMod2__/icons/ingots/silver.png",
		subgroup = "raw-material",
		color_hint = { text = "Ag" },
		order = "a[smelting]-g[silver]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "platinum-ingot",
		icon = "__JMod2__/icons/ingots/platinum.png",
		subgroup = "raw-material",
		color_hint = { text = "Pt" },
		order = "a[smelting]-g[platinum]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "lead-ingot",
		icon = "__JMod2__/icons/ingots/lead.png",
		subgroup = "raw-material",
		color_hint = { text = "Pb" },
		order = "a[smelting]-g[lead]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "tin-ingot",
		icon = "__JMod2__/icons/ingots/tin.png",
		subgroup = "raw-material",
		color_hint = { text = "Sn" },
		order = "a[smelting]-g[tin]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "meteorite-ingot",
		icon = "__JMod2__/icons/ingots/meteorite.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[meteorite]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "crimtane-ingot",
		icon = "__JMod2__/icons/ingots/crimtane.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[crimtane]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "demonite-ingot",
		icon = "__JMod2__/icons/ingots/demonite.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[demonite]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "hellstone-ingot",
		icon = "__JMod2__/icons/ingots/hellstone.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[hellstone]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "silver-plate",
		icon = "__JMod2__/icons/plates/silver.png",
		subgroup = "raw-material",
		color_hint = { text = "Ag" },
		order = "a[smelting]-a[silver-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "platinum-plate",
		icon = "__JMod2__/icons/plates/platinum.png",
		subgroup = "raw-material",
		color_hint = { text = "Pt" },
		order = "a[smelting]-a[platinum-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "lead-plate",
		icon = "__JMod2__/icons/plates/lead.png",
		subgroup = "raw-material",
		color_hint = { text = "Pb" },
		order = "a[smelting]-a[lead-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "tin-plate",
		icon = "__JMod2__/icons/plates/tin.png",
		subgroup = "raw-material",
		color_hint = { text = "Sn" },
		order = "a[smelting]-a[tin-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "meteorite-plate",
		icon = "__JMod2__/icons/plates/meteorite.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[meteorite-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "crimtane-plate",
		icon = "__JMod2__/icons/plates/crimtane.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[crimtane-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "demonite-plate",
		icon = "__JMod2__/icons/plates/demonite.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[demonite-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "hellstone-plate",
		icon = "__JMod2__/icons/plates/hellstone.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[hellstone-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "wooden-dice",
		icons =
		{
			{icon = "__JMod2__/icons/media/terraria/die-c1.png", tint={r=0.749,g=0.561,b=0.435,a=1}},
			{icon = "__JMod2__/icons/media/terraria/die-c2.png", tint={r=0.216,g=0.149,b=0.098,a=1}}
		},
		subgroup = "raw-material",
		order = "b[dice]-a[wooden]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 10,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "ice-dice",
		icons =
		{
			{icon = "__JMod2__/icons/media/terraria/die-c1.png", tint={r=0.655,g=0.867,b=0.969,a=1}},
			{icon = "__JMod2__/icons/media/terraria/die-c2.png", tint={r=0.145,g=0.486,b=0.875,a=1}}
		},
		subgroup = "raw-material",
		order = "b[dice]-a[ice]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 10,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "glass-dice",
		icons =
		{
			{icon = "__JMod2__/icons/media/terraria/die-c1.png", tint={r=0.878,g=1,b=1,a=0.75}},
			{icon = "__JMod2__/icons/media/terraria/die-c2.png", tint={r=0.725,g=0.902,b=0.902,a=1}}
		},
		subgroup = "raw-material",
		order = "b[dice]-a[glass]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 10,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "corruption-dice",
		icons =
		{
			{icon = "__JMod2__/icons/media/terraria/die-c1.png", tint={r=0.388,g=0.290,b=0.733,a=1}},
			{icon = "__JMod2__/icons/media/terraria/die-c2.png", tint={r=0.200,g=0.188,b=0.416,a=1}}
		},
		subgroup = "raw-material",
		order = "b[dice]-a[corruption]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 10,
		ingredient_to_weight_coefficient = 1
	},
	{
		type = "item",
		name = "gingerbread-plate",
		icon = "__JMod2__/icons/plates/gingerbread.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[gingerbread-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
    {
		type = "ammo",
		name = "musket-ball",
		icon = "__JMod2__/icons/media/terraria/musket-ball.png",
		ammo_category = "bullet",
		ammo_type = {
			action = {
				type = "direct",
				action_delivery = {
					type = "instant",
					source_effects = {
						{
							type = "create-explosion",
							entity_name = "explosion-gunshot"
						}
					},
					target_effects = {
						{
							type = "create-entity",
							entity_name = "explosion-hit",
							offsets = {{0, 0.5}},
							offset_deviation = {{-0.5, -0.5}, {0.5, 0.5}}
						},
						{
							type = "damage",
							damage = {amount=7, type="physical"}
						}
					}
				}
			}
		},
		magazine_size = 1,
		subgroup = "ammo",
		order = "a[basic-clips]-A[musket-ball]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		stack_size = 1000,
		weight = 0.5*kg
    },
	{
		type = "ammo",
		name = "musket-ball-meteor",
		icon = "__JMod2__/icons/media/terraria/musket-ball-meteor.png",
		ammo_category = "bullet",
		ammo_type = {
			action = {
				type = "direct",
				action_delivery = {
					type = "instant",
					source_effects = {
						{
							type = "create-explosion",
							entity_name = "explosion-gunshot"
						}
					},
					target_effects = {
						{
							type = "create-entity",
							entity_name = "explosion-hit",
							offsets = {{0, 0.5}},
							offset_deviation = {{-0.5, -0.5}, {0.5, 0.5}}
						},
						{
							type = "damage",
							damage = {amount=8, type="physical"}
						}
					}
				}
			}
		},
		magazine_size = 1,
		subgroup = "ammo",
		order = "a[basic-clips]-A[musket-ball-meteor]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		stack_size = 1000,
		ingredient_to_weight_coefficient = 1
    },
	{
		type = "ammo",
		name = "musket-ball-silver",
		icon = "__JMod2__/icons/media/terraria/musket-ball-silver.png",
		ammo_category = "bullet",
		ammo_type = {
			action = {
				type = "direct",
				action_delivery = {
					type = "instant",
					source_effects = {
						{
							type = "create-explosion",
							entity_name = "explosion-gunshot"
						}
					},
					target_effects = {
						{
							type = "create-entity",
							entity_name = "explosion-hit",
							offsets = {{0, 0.5}},
							offset_deviation = {{-0.5, -0.5}, {0.5, 0.5}}
						},
						{
							type = "damage",
							damage = {amount=9, type="physical"}
						}
					}
				}
			}
		},
		magazine_size = 1,
		subgroup = "ammo",
		order = "a[basic-clips]-A[musket-ball-silver]",
		inventory_move_sound = item_sounds.wood_inventory_move,
		pick_sound = item_sounds.wood_inventory_pickup,
		drop_sound = item_sounds.wood_inventory_move,
		stack_size = 1000,
		ingredient_to_weight_coefficient = 1
    },
	{
		type = "item",
		name = "blue-potion",
		icons = {
			{icon = "__JMod2__/icons/media/terraria/bottle-c.png", tint={r=0,g=0,b=1,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle-c-overlay.png", tint={r=0.5,g=0.5,b=1,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle.png"}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[potion-blue]",
		inventory_move_sound = item_sounds.metal_small_invmissingentory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "red-potion",
		icons = {
			{icon = "__JMod2__/icons/media/terraria/bottle-c.png", tint={r=1,g=0,b=0,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle-c-overlay.png", tint={r=1,g=0.5,b=0.5,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle.png"}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[potion-red]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "green-potion",
		icons = {
			{icon = "__JMod2__/icons/media/terraria/bottle-c.png", tint={r=0,g=1,b=0,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle-c-overlay.png", tint={r=0.5,g=1,b=0.5,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle.png"}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[potion-green]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "tool",
		name = "minecraft-science-pack",
		icon = "__JMod2__/icons/media/minecraft/science-pack.png",
		subgroup = "science-pack",
		color_hint = { text = "A" },
		order = "x[other]-a[minecraft]",
		inventory_move_sound = item_sounds.science_inventory_move,
		pick_sound = item_sounds.science_inventory_pickup,
		drop_sound = item_sounds.science_inventory_move,
		stack_size = 200,
		weight = 1 * kg,
		durability = 1,
		durability_description_key = "description.science-pack-remaining-amount-key",
		factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
		durability_description_value = "description.science-pack-remaining-amount-value",
	},
	{
		type = "item",
		name = "xp-ingot",
		icon = "__JMod2__/icons/ingots/xp.png",
		icon_size = 76,
		pictures = {
			{size = 76, filename = "__JMod2__/icons/ingots/xp.png", scale = 0.5},
		},
		subgroup = "raw-material",
		order = "a[smelting]-g[xp]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "xp-plate",
		icon = "__JMod2__/icons/plates/xp.png",
		icon_size = 76,
		pictures = {
			{size = 76, filename = "__JMod2__/icons/plates/xp.png", scale = 0.5},
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[xp-plate]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "xp-gear-wheel",
		icon = "__JMod2__/icons/gears/xp.png",
		icon_size = 76,
		pictures = {
			{size = 76, filename = "__JMod2__/icons/gears/xp.png", scale = 0.5},
		},
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[xp-gear-wheel]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "cobalt-ore",
		icon = "__JMod2__/icons/media/nms/cobalt.png",
		subgroup = "raw-resource",
		order = "d[cobalt-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "ionized-cobalt",
		icon = "__JMod2__/icons/media/nms/ionized-cobalt.png",
		subgroup = "raw-resource",
		order = "d[cobalt-ionized]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "pure-iron",
		icon = "__JMod2__/icons/media/nms/pure-iron.png",
		subgroup = "raw-resource",
		order = "d[iron-pure]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "dirty-bronze",
		icon = "__JMod2__/icons/media/nms/dirty-bronze.png",
		subgroup = "raw-resource",
		order = "d[dirty-bronze]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "herox",
		icon = "__JMod2__/icons/media/nms/herox.png",
		subgroup = "raw-resource",
		order = "d[herox]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "lemmium",
		icon = "__JMod2__/icons/media/nms/lemmium.png",
		subgroup = "raw-resource",
		order = "d[lemmium]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "geodesite",
		icon = "__JMod2__/icons/media/nms/geodesite.png",
		subgroup = "raw-resource",
		order = "d[geodesite]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "pyrite",
		icon = "__JMod2__/icons/media/nms/pyrite.png",
		subgroup = "raw-resource",
		order = "d[pyrite]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "fusion-ignitor",
		icon = "__JMod2__/icons/media/nms/fusion-ignitor.png",
		subgroup = "intermediate-product",
		order = "a[fusion-ignitor]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "quartz-ore",
		icon = "__JMod2__/icons/media/satisfactory/quartz-ore.png",
		subgroup = "raw-resource",
		order = "d[quartz-ore]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "di-hydrogen",
		icon = "__JMod2__/icons/media/nms/di-hydrogen.png",
		subgroup = "raw-resource",
		order = "d[di-hydrogen]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "marrow-bulb",
		icon = "__JMod2__/icons/media/nms/marrow-bulb.png",
		pictures =
		{
			layers =
			{
				{
					size = 64,
					filename = "__JMod2__/icons/media/nms/marrow-bulb.png",
					scale = 0.5
				},
				{
					draw_as_light = true,
					size = 64,
					filename = "__JMod2__/icons/media/nms/marrow-bulb-glow.png",
					scale = 0.5
				}
			}
		},
		subgroup = "agriculture-processes",
		order = "a[marrow-bulb]",
		plant_result = "cave-marrow-tree",
		place_result = "cave-marrow-tree",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 100,
		weight = 500 * grams,
		spoil_ticks = 162000,
		spoil_result = "spoilage"
	},
	{
		type = "item",
		name = "paraffinium",
		icon = "__JMod2__/icons/media/nms/paraffinium-1.png",
		pictures =
		{
			{size = 64, filename = "__JMod2__/icons/media/nms/paraffinium-1.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/paraffinium-2.png", scale = 0.5},
			{size = 64, filename = "__JMod2__/icons/media/nms/paraffinium-3.png", scale = 0.5}
		},
		subgroup = "raw-resource",
		order = "d[paraffinium]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 100,
		weight = 1 * kg
	},
	{
		type = "item",
		name = "metal-plating",
		icon = "__JMod2__/icons/media/nms/metal-plating.png",
		subgroup = "intermediate-product",
		order = "a[metal-plating-1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "refined-metal-plating",
		icon = "__JMod2__/icons/media/nms/refined-metal-plating.png",
		subgroup = "intermediate-product",
		order = "a[metal-plating-2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "pal-metal-plating",
		icon = "__JMod2__/icons/media/nms/pal-metal-plating.png",
		subgroup = "intermediate-product",
		order = "a[metal-plating-3]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "aronium",
		icon = "__JMod2__/icons/media/nms/aronium.png",
		subgroup = "raw-resource",
		order = "d[aronium]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "hydrogel",
		icon = "__JMod2__/icons/jelly.png",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[hydrogel]",
		inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 50
	},
	{
		type = "item",
		name = "netherrack",
		icon = "__JMod2__/icons/media/minecraft/netherrack.png",
		subgroup = "raw-resource",
		order = "d[netherrack]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "netherite-scrap",
		icon = "__JMod2__/icons/media/minecraft/netherite-scrap.png",
		subgroup = "raw-resource",
		order = "d[netherite-scrap]",
		inventory_move_sound = item_sounds.resource_inventory_move,
		pick_sound = item_sounds.resource_inventory_pickup,
		drop_sound = item_sounds.resource_inventory_move,
		stack_size = 50,
		weight = 2 * kg
	},
	{
		type = "item",
		name = "netherite-ingot",
		icon = "__JMod2__/icons/ingots/netherite.png",
		subgroup = "raw-material",
		order = "a[smelting]-g[netherite]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "power-waster",
		icon = "__JMod2__/icons/power-waster.png",
		subgroup = "energy",
		order = "b[steam-power]-c[power-waster]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		place_result = "power-waster",
		stack_size = 50
	},
	{
		type = "item",
		name = "paper-pulp",
		icon = "__JMod2__/icons/media/terraria/paper-pulp.png",
		subgroup = "raw-material",
		order = "g[paper-pulp]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
	{
		type = "item",
		name = "paper",
		icon = "__JMod2__/icons/media/minecraft/paper.png",
		subgroup = "raw-material",
		order = "g[paper]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 100
	},
    {
        type = "item",
        name = "pkmn-gym",
        icon = "__JMod2__/icons/media/pkmn/gym.png",
        icon_size = 96,
        subgroup = "production-machine",
        order = "-a[pkmn-gym]",
        place_result = "pkmn-gym",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
        stack_size = 50
    },
    {
		type = "item",
		name = "pkmn-pokeball",
		icon = "__JMod2__/icons/media/pkmn/pokeball.png",
		subgroup = "intermediate-product",
		order = "p[pokeball]",
        inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "pkmn-pokedex",
		icon = "__JMod2__/icons/media/pkmn/pokedex.png",
		subgroup = "intermediate-product",
		order = "p[pokedex]",
        inventory_move_sound = item_sounds.electric_small_inventory_move,
		pick_sound = item_sounds.electric_small_inventory_pickup,
		drop_sound = item_sounds.electric_small_inventory_move,
		stack_size = 200
	},
	{
		type = "item",
		name = "pkmn-trainer",
		icon = "__JMod2__/icons/media/pkmn/trainer.png",
		icon_size = 56,
		subgroup = "intermediate-product",
		order = "p[trainer]",
        inventory_move_sound = item_sounds2.agriculture_inventory_move,
		pick_sound = item_sounds2.agriculture_inventory_pickup,
		drop_sound = item_sounds2.agriculture_inventory_move,
		stack_size = 200,
        weight = 32 * kg --average weight of 10-year-old boy
	},
    --Badges may have to have their weight rased from 25 grams to an unrealistic number for ballancing
	{
		type = "item",
		name = "pkmn-badge-boulder",
		icon = "__JMod2__/icons/media/pkmn/badge-boulder.png",
		subgroup = "intermediate-product",
		order = "p[badge-1]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-cascade",
		icon = "__JMod2__/icons/media/pkmn/badge-cascade.png",
		subgroup = "intermediate-product",
		order = "p[badge-2]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-thunder",
		icon = "__JMod2__/icons/media/pkmn/badge-thunder.png",
		subgroup = "intermediate-product",
		order = "p[badge-3]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-rainbow",
		icon = "__JMod2__/icons/media/pkmn/badge-rainbow.png",
		subgroup = "intermediate-product",
		order = "p[badge-4]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-soul",
		icon = "__JMod2__/icons/media/pkmn/badge-soul.png",
		subgroup = "intermediate-product",
		order = "p[badge-5]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-marsh",
		icon = "__JMod2__/icons/media/pkmn/badge-marsh.png",
		subgroup = "intermediate-product",
		order = "p[badge-6]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-volcano",
		icon = "__JMod2__/icons/media/pkmn/badge-volcano.png",
		subgroup = "intermediate-product",
		order = "p[badge-7]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
	{
		type = "item",
		name = "pkmn-badge-earth",
		icon = "__JMod2__/icons/media/pkmn/badge-earth.png",
		subgroup = "intermediate-product",
		order = "p[badge-8]",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 200,
        weight = 25
	},
    {
        --TODO: make obtainable
		type = "item",
		name = "harvest",
		icon = "__JMod2__/icons/media/atf/harvest.png",
        icon_size = 128,
		pictures =
		{
			{size = 128, filename = "__JMod2__/icons/media/atf/harvest.png", scale = 0.5, shift = {0, -0.5}},
		},
		subgroup = "raw-resource",
		order = "atf[harvest]",
		inventory_move_sound = item_sounds2.ice_inventory_move,
		pick_sound = item_sounds2.ice_inventory_pickup,
		drop_sound = item_sounds2.ice_inventory_move,
		stack_size = 200,
		weight = 250
	},
    {
		type = "item",
		name = "juice-booster",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/syringe.png",icon_size = 136},
			{icon = "__JMod2__/icons/media/big-pharma/syringe-c.png", tint={r=0.465,g=0.718,b=0.608,a=1},icon_size = 136}
		},
		subgroup = "raw-material",
		order = "atf[booster]-a[1]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 0.75
	},
    {  
		type = "item",
		name = "rage-booster",
		icons =
		{
			{icon = "__JMod2__/icons/media/big-pharma/syringe.png",icon_size = 136},
			{icon = "__JMod2__/icons/media/big-pharma/syringe-c.png", tint={r=0.901,g=0.282,b=0.14,a=1},icon_size = 136}
		},
		subgroup = "raw-material",
		order = "atf[booster]-a[2]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50,
		ingredient_to_weight_coefficient = 0.75
	},
    {
		type = "item",
		name = "living-glass",
		icon = "__JMod2__/icons/media/nms/living-glass.png",
		subgroup = "intermediate-product",
		order = "a[smelting]-b[glass-living]",
		inventory_move_sound = item_sounds.metal_small_inventory_move,
		pick_sound = item_sounds.metal_small_inventory_pickup,
		drop_sound = item_sounds.metal_small_inventory_move,
		stack_size = 50
	},
    {
        type = "item",
        name = "mam",
        icons = {
            {icon = "__base__/graphics/icons/lab.png", tint={r=1,g=0.781,b=0.31,a=1}}
        },
        subgroup = "production-machine",
        order = "z[lab2]",
        inventory_move_sound = item_sounds.lab_inventory_move,
        pick_sound = item_sounds.lab_inventory_pickup,
        drop_sound = item_sounds.lab_inventory_move,
        place_result = "mam",
        stack_size = 10
    },
})

add_wood("ash")
add_wood("bamboo")
add_wood("birch")
add_wood("boreal")
add_wood("cactus")
add_wood("cherry")
add_wood("dark-oak")
add_wood("dynasty")
add_wood("ebon")
add_wood("mahogany")
add_wood("palm")
add_wood("pearl")
add_wood("shade")
add_wood("spooky")

add_apricorn("white",{r=1,g=0.954,b=0.828,a=1})
add_apricorn("black",{r=0.306,g=0.306,b=0.306,a=1})
add_apricorn("brown",{r=0.715,g=0.322,b=0.100,a=1})
add_apricorn("green",{r=0.602,g=1,b=0.301,a=1})
add_apricorn("pink",{r=1,g=0.301,b=0.617,a=1})
add_apricorn("blue",{r=0.301,g=0.662,b=1,a=1})
add_apricorn("red",{r=1,g=0.301,b=0.301,a=1})
add_apricorn("yellow",{r=1,g=0.842,b=0.301,a=1})
