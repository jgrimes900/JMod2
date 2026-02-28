data:extend{
	{
		type = "fluid",
		name = "blood",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.706, 0.192, 0.192},
		flow_color = {0.706, 0.192, 0.192},
		icon = "__JMod2__/icons/media/rim/blood.png",
		order = "a[fluid]-r[rim]-a[blood]"
	},
	{
		type = "fluid",
		name = "fat",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.843, 0.816, 0.678},
		flow_color = {0.843, 0.816, 0.678},
		icon = "__JMod2__/icons/media/rim/fat.png",
		order = "a[fluid]-r[rim]-a[fat]",
		fuel_value = "2.5MJ"
	},
	{
		type = "fluid",
		name = "burnfuel",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {1, 0.43, 0.0},
		flow_color = {1, 0.43, 0.0},
		icon = "__JMod2__/icons/media/rim/burnfuel.png",
		order = "a[fluid]-r[rim]-b[burnfuel]",
		fuel_value = "0.3MJ"
	},
	{
		type = "fluid",
		name = "nutrient-paste",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.494, 0.537, 0.42},
		flow_color = {0.494, 0.537, 0.42},
		icon = "__JMod2__/icons/media/rim/nutrient-paste.png",
		order = "a[fluid]-r[rim]-c[nutrient-paste]"
	},
	{
		type = "fluid",
		name = "sewage",
		subgroup = "fluid",
		default_temperature = 45,
		base_color = {0.258, 0.156, 0.07},
		flow_color = {0.258, 0.156, 0.07},
		icon = "__JMod2__/icons/media/rim/sewage.png",
		order = "a[fluid]-z[sewage]"
	},
	{
		type = "fluid",
		name = "cum",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.941, 0.914, 0.698},
		flow_color = {0.941, 0.914, 0.698},
		icon = "__JMod2__/icons/cum.png",
		order = "a[fluid]-r[cum]"
	},
	{
		type = "fluid",
		name = "glitch",
		subgroup = "fluid",
		default_temperature = 255,
		base_color = {0.847, 0.098, 0.149},
		flow_color = {0.443, 0.800, 0.914},
		icon = "__JMod2__/icons/glitch.png",
		order = "a[fluid]-r[glitch]"
	},
	{
		type = "fluid",
		name = "refined-oil",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.937, 0.937, 0.322},
		flow_color = {1, 0.776, 0.259},
		icon = "__JMod2__/icons/media/palworld/hq-pal-oil.png",
		order = "a[fluid]-r[refined-oil]"
	},
	{
		type = "fluid",
		name = "maraxsis-hydrogen", --named for compatability with the Maraxsis planet mod
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {1, 1, 1},
		flow_color = {1, 1, 1},
		icon = "__JMod2__/icons/media/dsp/hydrogen.png",
		order = "a[fluid]-r[hydrogen]",
		gas_temperature = 15,
		fuel_value = "0.54MJ"
	},
	{
		type = "fluid",
		name = "oxygen",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {1, 0.1, 0.1},
		flow_color = {1, 0.1, 0.1},
		icon = "__JMod2__/icons/oxygen.png",
		order = "a[fluid]-r[oxygen]",
		gas_temperature = 15
	},
	{
		type = "fluid",
		name = "antimatter",
		subgroup = "fluid",
		default_temperature = 5000,
		base_color = {0.09, 0.125, 0.161},
		flow_color = {0.337, 0.565, 0.671},
		icon = "__JMod2__/icons/media/dsp/antimatter.png",
		order = "a[fluid]-r[antimatter]",
		fuel_value = "24MJ"
	},
	{
		type = "fluid",
		name = "remnent",
		subgroup = "fluid",
		default_temperature = 1500,
		base_color = {0.651, 0.651, 0.651},
		flow_color = {0.898, 0.898, 0.898},
		icon = "__JMod2__/icons/media/fnaf/remnant.png",
		order = "a[fluid]-r[remnent]"
	},
	{
		type = "fluid",
		name = "coal-creosote",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.235, 0.106, 0.024},
		flow_color = {0.733, 0.404, 0.180},
		icons = 
		{
			{icon = "__JMod2__/icons/creosote.png", tint={r=0.716,g=0.559,b=0.452,a=1}, icon_size = 64},
			{icon = "__base__/graphics/icons/coal.png", icon_size = 64, scale = 0.25, shift={8,8}},
		},
		order = "a[fluid]-r[creosote]"
	},
	{
		type = "fluid",
		name = "wood-creosote",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.235, 0.106, 0.024},
		flow_color = {0.733, 0.404, 0.180},
		icons = 
		{
			{icon = "__JMod2__/icons/creosote.png", tint={r=0.716,g=0.559,b=0.452,a=1}, icon_size = 64},
			{icon = "__base__/graphics/icons/wood.png", icon_size = 64, scale = 0.25, shift={8,8}},
		},
		order = "a[fluid]-r[creosote]"
	},
	{
		type = "fluid",
		name = "residual-goop",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.62, 0.875, 0.467},
		flow_color = {0.60, 0.655, 0.314},
		icon = "__JMod2__/icons/media/nms/residual-goop.png",
		order = "a[fluid]-t[trash-residual-goop]"
	},
	{
		type = "fluid",
		name = "viscous-fluids",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.459, 0.4, 0.275},
		flow_color = {0.38, 0.431, 0.098},
		icon = "__JMod2__/icons/media/nms/viscous-fluids.png",
		order = "a[fluid]-t[trash-viscous-fluids]"
	},
	{
		type = "fluid",
		name = "living-slime",
		subgroup = "fluid",
		default_temperature = 98,
		base_color = {0.722, 0.353, 0.78},
		flow_color = {0.996, 0.008, 0.922},
		icon = "__JMod2__/icons/media/nms/living-slime.png",
		order = "a[fluid]-t[trash-living-slime]"
	},
	{
		type = "fluid",
		name = "xp",
		subgroup = "fluid",
		default_temperature = 300,
		base_color = {0.289, 0.798, 0.202},
		flow_color = {0.906, 1, 0},
		icon = "__JMod2__/icons/media/minecraft/xp.png",
        icon_size = 76,
		order = "a[fluid]-t[xp]"
	},
	{
		type = "fluid",
		name = "nitrogen",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {1, 0.886, 0.573},
		flow_color = {1, 0.886, 0.573},
		icon = "__JMod2__/icons/media/nms/nitrogen.png",
		order = "a[fluid]-r[nitrogen]",
		gas_temperature = 15
	},
	{
		type = "fluid",
		name = "sulphurine",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.635, 0.945, 0.718},
		flow_color = {0.635, 0.945, 0.718},
		icon = "__JMod2__/icons/media/nms/sulphurine.png",
		order = "a[fluid]-r[sulphurine]",
		gas_temperature = 15
	},
	{
		type = "fluid",
		name = "radon",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.965, 0.82, 0.953},
		flow_color = {0.965, 0.82, 0.953},
		icon = "__JMod2__/icons/media/nms/radon.png",
		order = "a[fluid]-r[radon]",
		gas_temperature = 15
	},
	{
		type = "fluid",
		name = "methane",
		subgroup = "fluid",
		default_temperature = 25,
		base_color = {0.592, 0.941, 0.976},
		flow_color = {0.592, 0.941, 0.976},
		icon = "__JMod2__/icons/media/nms/methane.png",
		order = "a[fluid]-r[methane]",
		gas_temperature = 15,
		fuel_value = "2.5MJ"
	},
	{
		type = "fluid",
		name = "sheol-fire",
		subgroup = "fluid",
		default_temperature = 2500,
		base_color = {0.827, 0.239, 0.655},
		flow_color = {1, 0.604, 0.0},
		icon = "__JMod2__/icons/media/minecraft/sheol-fire.png",
		order = "a[fluid]-t[trash-viscous-fluids]"
	},
	{
		type = "fluid",
		name = "molten-netherite",
		subgroup = "fluid",
		default_temperature = 6660,
		base_color = {0.061, 0.022, 0},
		flow_color = {0.329, 0.145, 0.119},
		icon = "__JMod2__/icons/molten/netherite.png",
		order = "b[new-fluid]-b[vulcanus]-a[molten-netherite]"
	},
	{
		type = "fluid",
		name = "molten-gold",
		subgroup = "fluid",
		default_temperature = 900,
		base_color = {0.53, 0.194, 0},
		flow_color = {0.93, 0.734, 0.20},
		icon = "__JMod2__/icons/molten/gold.png",
		order = "b[new-fluid]-b[vulcanus]-a[molten-gold]"
	},
}
