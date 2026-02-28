if mods["10-quadrillion-chicken-nuggets"] then
	data:extend({
		{
			type = "recipe",
			name = "collagen-from-bone",
			energy_required = 1.25,
			order = "a[organic]-a[bone]",
			auto_recycle = false,
			ingredients =
			{
				{type = "item", name = "bone", amount = 2},
			},
			results = {
				{type="item", name="collagen", amount=3},
			}
		},
		{
			type = "recipe",
			name = "fox-2",
			energy_required = 3.5,
			category = "organic",
			subgroup = "agriculture-processes",
			order = "a[organic]-a[fox]",
			auto_recycle = false,
			ingredients =
			{
				{type = "item", name = "collagen", amount = 15},
				{type = "fluid", name = "blood", amount = 35},
				{type = "fluid", name = "nutrient-paste", amount = 20},
			},
			results = {
				{type="item", name="fox", amount=1},
			}
		},
		{
			type = "recipe",
			name = "hydrogen-fat-use",
			icon = "__JMod2__/icons/missing.png",
			subgroup = "intermediate-product",
			category = "chemistry",
			ingredients =
			{
				{type = "item", name = "biter-fat", amount = 5},
				{type = "fluid", name = "maraxsis-hydrogen", amount = 100},
			},
			results = {
				{type="fluid", name="fat", amount=25},
				{type = "fluid", name = "maraxsis-hydrogen", amount = 25}
			},
			allow_productivity = true,
			auto_recycle = false,
			energy_required = 3.5,
		},
	})
end
if mods["transplutonic"] then
	data:extend({
		{
			type = "recipe",
			name = "antimatter",
			energy_required = 1,
			category = "particle-target",
			icon = "__JMod2__/icons/media/dsp/antimatter.png",
			allow_productivity = true,
			subgroup = "fluid-recipes",
			auto_recycle = false,
			ingredients =
			{
				{type = "fluid", name = "electron-beam", amount = 25},
			},
			results = {
				{type="fluid", name="antimatter", amount=25},
				{type="fluid", name="maraxsis-hydrogen", amount=25},
			}
		},
		{
			type = "recipe",
			name = "deuterium",
			category = "chemistry",
			energy_required = 2.5,
			hide_from_player_crafting = false,
			ingredients =
			{
				{type = "fluid", name = "maraxsis-hydrogen", amount = 100}
			},
			results =
			{
				{type = "fluid", name = "deuterium", amount = 50},
			},
			maximum_productivity = 1,
			allow_productivity = true,
			icon = "__transplutonic__/graphics/gas-deuterium.png",
			group = "transplutonic",
			subgroup = "tp-chemistry",
			order = "b", 
			crafting_machine_tint =
			{
				primary = {r = 76, g = 223, b = 252, a = 255},
				secondary = {r = 18, g = 169, b = 199, a = 255}, 
				tertiary = {r = 98, g = 157, b = 168, a = 255}, 
				quaternary = {r = 36, g = 77, b = 87, a = 255}, 
			}
		},
	})
end
if data.raw.item["titanium-plate"] then
	data:extend({
		{
			type = "recipe",
			name = "titanium-crystal",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "titanium-plate", amount = 3},
				{type = "item", name = "organic-crystal", amount = 1},
			},
			results = {
				{type = "item", name = "titanium-crystal", amount = 1}
			},
			allow_productivity = true,
			energy_required = 4,
		},
		{
			type = "recipe",
			name = "carbon-nanotube",
			category = "chemistry",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "graphene", amount = 3},
				{type = "item", name = "titanium-plate", amount = 1}
			},
			results = {
				{type = "item", name = "carbon-nanotube", amount = 2}
			},
			allow_productivity = true,
			auto_recycle = false,
			energy_required = 4,
		},
	})
elseif data.raw.item["aluminum-plate"] then
	data:extend({
		{
			type = "recipe",
			name = "titanium-crystal",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "aluminum-plate", amount = 3},
				{type = "item", name = "organic-crystal", amount = 1},
			},
			results = {
				{type = "item", name = "titanium-crystal", amount = 1}
			},
			allow_productivity = true,
			energy_required = 4,
		},
		{
			type = "recipe",
			name = "carbon-nanotube",
			category = "chemistry",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "graphene", amount = 3},
				{type = "item", name = "aluminum-plate", amount = 1}
			},
			results = {
				{type = "item", name = "carbon-nanotube", amount = 2}
			},
			allow_productivity = true,
			auto_recycle = false,
			energy_required = 4,
		},
	})
else
	data:extend({
		{
			type = "recipe",
			name = "titanium-crystal",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "iron-plate", amount = 3},
				{type = "item", name = "organic-crystal", amount = 1},
			},
			results = {
				{type = "item", name = "titanium-crystal", amount = 1}
			},
			allow_productivity = true,
			energy_required = 4,
		},
		{
			type = "recipe",
			name = "carbon-nanotube",
			category = "chemistry",
			enabled = false,
			ingredients =
			{
				{type = "item", name = "graphene", amount = 3},
				{type = "item", name = "iron-plate", amount = 1}
			},
			results = {
				{type = "item", name = "carbon-nanotube", amount = 2}
			},
			allow_productivity = true,
			auto_recycle = false,
			energy_required = 4,
		},
	})
end

