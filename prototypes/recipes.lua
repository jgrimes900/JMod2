data:extend({
	{
		type = "recipe",
		name = "quartz-crystal",
		ingredients =
		{
			{type = "item", name = "quartz-ore", amount = 5},
		},
		results = {{type="item", name="quartz-crystal", amount=3}},
		energy_required = 8,
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "crystal-oscillator",
		ingredients =
		{
			{type = "item", name = "quartz-crystal", amount = 10},
			{type = "item", name = "plastic-bar", amount = 7},
			{type = "item", name = "ai-limiter", amount = 1},
		},
		results = {{type="item", name="crystal-oscillator", amount=1}},
		energy_required = 32,
	},
	{
		type = "recipe",
		name = "ai-limiter",
		ingredients =
		{
			{type = "item", name = "copper-cable", amount = 5},
			{type = "item", name = "plastic-bar", amount = 7},
		},
		results = {{type="item", name="ai-limiter", amount=2}},
		energy_required = 15,
	},
	{
		type = "recipe",
		name = "computer",
		ingredients =
		{
			{type = "item", name = "electronic-circuit", amount = 4},
			{type = "item", name = "coated-cable", amount = 8},
			{type = "item", name = "plastic-bar", amount = 16},
		},
		results = {{type="item", name="computer", amount=1}},
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "computer-2",
		ingredients =
		{
			{type = "item", name = "electronic-circuit", amount = 3},
			{type = "item", name = "crystal-oscillator", amount = 1},
		},
		results = {{type="item", name="computer", amount=2}},
		energy_required = 36,
	},
	{
		type = "recipe",
		name = "resin-from-wood",
		category = "organic",
		subgroup = "agriculture-processes",
		allow_productivity = false,
		energy_required = 4,
		ingredients = {{type = "item", name = "wood", amount = 4}},
		results = {{type="item", name="resin", amount=3}},
		crafting_machine_tint =
		{
			primary = {r = 0.8, g = 0.9, b = 1, a = 1.000},
			secondary = {r = 0.8, g = 0.2, b = 0.0, a = 1.000},
		}
	},
	{
		type = "recipe",
		name = "rubber",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "resin", amount = 2}
		},
		results = {{type="item", name="rubber", amount=1}},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "glass",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "sand", amount = 5}
		},
		results = {{type="item", name="glass", amount=3}},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "tire",
		ingredients =
		{
			{type = "item", name = "rubber", amount = 5},
			{type = "item", name = "iron-plate", amount = 2},
		},
		results = {{type="item", name="tire", amount=1}},
		energy_required = 15,
	},
	{
		type = "recipe",
		name = "iron-cable",
		ingredients = {{type = "item", name = "iron-plate", amount = 1}},
		results = {{type="item", name="iron-cable", amount=2}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "coated-cable",
		ingredients = {
			{type = "item", name = "copper-cable", amount = 9},
			{type = "item", name = "rubber", amount = 6}
		},
		results = {{type="item", name="coated-cable", amount=20}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "copper-stick",
		ingredients = {{type = "item", name = "copper-plate", amount = 1}},
		results = {{type="item", name="copper-stick", amount=2}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "copper-gear-wheel",
		ingredients = {{type = "item", name = "copper-plate", amount = 2}},
		results = {{type="item", name="copper-gear-wheel", amount=1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "inverted-circuit",
		ingredients =
		{
		  {type = "item", name = "copper-plate", amount = 1},
		  {type = "item", name = "iron-cable", amount = 3}
		},
		results = {{type="item", name="inverted-circuit", amount=1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "casting-thing",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-thing]",
		icon = "__JMod2__/icons/casting-thing.png",
		ingredients =
		{
			{type = "fluid", name = "molten-iron", amount = 20, fluidbox_multiplier = 10},
		},
		energy_required = 3.2,
		allow_decomposition = false,
		results = {{type = "item", name = "thing", amount = 1}},
		allow_productivity = false
	},
	{
		type = "recipe",
		name = "data",
		category = "computing",
		icon = "__JMod2__/icons/part-electronic-data.png",
		ingredients =
		{
			{type = "fluid", name = "fluoroketone-cold", amount = 500},
			{type = "item", name = "hard-drive", amount = 1}
		},
		energy_required = 12,
		allow_decomposition = false,
		results = {{type = "item", name = "data", amount = 1},{type = "fluid", name = "fluoroketone-hot", amount = 500}},
		allow_productivity = false
	},
	{
		type = "recipe",
		name = "iron-screw",
		ingredients = {{type = "item", name = "iron-stick", amount = 2}},
		results = {{type="item", name="iron-screw", amount=1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "casting-iron-screw",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-iron-screw]",
		icon = "__JMod2__/icons/casting-thing.png",
		ingredients =
		{
			{type = "fluid", name = "molten-iron", amount = 20, fluidbox_multiplier = 10},
		},
		energy_required = 3.2,
		allow_decomposition = false,
		results = {{type = "item", name = "iron-screw", amount = 1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "blood-from-eggs",
		energy_required = 7.5,
		category = "pasting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "biter-egg", amount = 3},
		},
		results = {{type = "fluid", name = "blood", amount = 50}},
		crafting_machine_tint =
		{
			primary = {r = 0.706, g = 0.192, b = 0.192, a = 1.000}
		}
	},
	{
		type = "recipe",
		name = "bloodstone",
		energy_required = 1.75,
		category = "crafting-with-fluid",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "blood", amount = 10},
		},
		results = {{type = "item", name = "bloodstone", amount = 1}}
	},
	{
		type = "recipe",
		name = "bloodcrete",
		energy_required = 2.25,
		category = "crafting-with-fluid",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "blood", amount = 10},
			{type = "item", name = "bloodstone", amount = 1}
		},
		results = {{type = "item", name = "bloodcrete", amount = 1}}
	},
	{
		type = "recipe",
		name = "giant-blood",
		energy_required = 11,
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "fluid", name = "blood", amount = 250}
		},
		results = {{type = "item", name = "giant-blood", amount = 2}}
	},
	{
		type = "recipe",
		name = "nutrient-paste-from-eggs",
		energy_required = 2.5,
		category = "pasting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "biter-egg", amount = 1},
		},
		results = {{type = "fluid", name = "nutrient-paste", amount = 5}},
		crafting_machine_tint =
		{
			primary = {r = 0.494, g = 0.537, b = 0.42, a = 1.000}
		}
	},
	{
		type = "recipe",
		name = "nutrient-paste-from-jellynut",
		energy_required = 2.5,
		category = "pasting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "jellynut", amount = 1},
		},
		results = {{type = "fluid", name = "nutrient-paste", amount = 5}},
		crafting_machine_tint =
		{
			primary = {r = 0.494, g = 0.537, b = 0.42, a = 1.000}
		}
	},
	{
		type = "recipe",
		name = "nutrient-paste-from-yumako",
		energy_required = 2.5,
		category = "pasting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "yumako", amount = 1},
		},
		results = {{type = "fluid", name = "nutrient-paste", amount = 5}},
		crafting_machine_tint =
		{
			primary = {r = 0.494, g = 0.537, b = 0.42, a = 1.000}
		}
	},
	{
		type = "recipe",
		name = "nutrient-paste-meal",
		energy_required = 3,
		category = "crafting-with-fluid",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "nutrient-paste", amount = 30}
		},
		results = {{type = "item", name = "rim-nutrient-paste-meal", amount = 1}},
		crafting_machine_tint =
		{
			primary = {r = 0.494, g = 0.537, b = 0.42, a = 1.000}
		}
	},
	{
		type = "recipe",
		name = "burnfuel",
		category = "organic",
		subgroup = "agriculture-processes",
		allow_productivity = true,
		energy_required = 4,
		ingredients = {{type = "item", name = "wood", amount = 2}},
		results = {{type="fluid", name="burnfuel", amount=15}},
		crafting_machine_tint =
		{
			primary = {r = 0.8, g = 0.9, b = 1, a = 1.000},
			secondary = {r = 0.8, g = 0.2, b = 0.0, a = 1.000},
		}
	},
	{
		type = "recipe",
		name = "nutroamine",
		category = "chemistry",
		energy_required = 1.25,
		ingredients =
		{
			{type = "fluid", name = "burnfuel", amount = 45},
			{type = "fluid", name = "ammonia", amount = 25}
		},
		results =
		{
			{type = "item", name = "nutroamine", amount = 1}
		},
		allow_productivity = true,
		crafting_machine_tint =
		{
			primary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000}, -- #fefeffff
			secondary = {r = 0.771, g = 0.771, b = 0.771, a = 1.000}, -- #c4c4c4ff
			tertiary = {r = 0.768, g = 0.665, b = 0.762, a = 1.000}, -- #c3a9c2ff
			quaternary = {r = 0.000, g = 0.000, b = 0.000, a = 1.000}, -- #000000ff
		}
	},
	{
		type = "recipe",
		name = "casting-plasteel",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-plasteel]",
		icon = "__JMod2__/icons/plates/plasteel.png",
		ingredients =
		{
			{type = "fluid", name = "crude-oil", amount = 500, fluidbox_multiplier = 10},
			{type = "item", name = "paldium-ore", amount = 5},
			{type = "item", name = "iron-ore", amount = 10},
		},
		energy_required = 6.4,
		results = {{type = "item", name = "plasteel-plate", amount = 1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "stone-to-paldium-crushing",
		icon = "__JMod2__/icons/media/palworld/paldium-ore.png",
		category = "crushing",
		subgroup="space-crushing",
		order = "b-a-a",
		auto_recycle = false,
		ingredients =
		{
			{type = "item", name = "stone", amount = 5},
		},
		energy_required = 2,
		results =
		{
			{type = "item", name = "paldium-ore", amount = 1}
		},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "dirt",
		icon = "__JMod2__/icons/dirt.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[dirt]",
		energy_required = 2.6,
		category = "crafting-with-fluid",
		auto_recycle = false,
		ingredients =
		{
			{type = "fluid", name = "sewage", amount = 60},
			{type = "item", name = "stone", amount = 3},
		},
		results = {
			{type = "item", name = "dirt", amount = 1},
			{type = "fluid", name = "water", amount = 20},
		}
	},
	{
		type = "recipe",
		name = "solid-fuel-from-sewage",
		icon = "__JMod2__/icons/solid-fuel-from-sewage.png",
		subgroup = "fluid-recipes",
		order = "b[fluid-chemistry]-c[solid-fuel-from-petroleum-gas]",
		energy_required = 3.5,
		category = "crafting-with-fluid",
		auto_recycle = false,
		ingredients =
		{
			{type = "fluid", name = "sewage", amount = 100}
		},
		results = {
			{type = "item", name = "solid-fuel", amount = 1},
			{type = "fluid", name = "water", amount = 60},
		},
		allow_decomposition = false
	},
	{
		type = "recipe",
		name = "extract-spark-plugs-from-engine-unit",
		ingredients =
		{
			{type = "item", name = "engine-unit", amount = 1}
		},
		results = {{type="item", name="spark-plug", amount=4}},
		energy_required = 7.5,
	},
	{
		type = "recipe",
		name = "anesthetic",
		category = "chemistry",
		energy_required = 2.3,
		ingredients =
		{
			{type = "item", name = "nutroamine", amount = 2},
			{type = "item", name = "blue-spice", amount = 5}
		},
		results =
		{
			{type = "item", name = "anesthetic", amount = 1}
		},
		allow_productivity = true,
		crafting_machine_tint =
		{
			primary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000}, -- #fefeffff
			secondary = {r = 0.771, g = 0.771, b = 0.771, a = 1.000}, -- #c4c4c4ff
			tertiary = {r = 0.768, g = 0.665, b = 0.762, a = 1.000}, -- #c3a9c2ff
			quaternary = {r = 0.000, g = 0.000, b = 0.000, a = 1.000}, -- #000000ff
		}
	},
	{
		type = "recipe",
		name = "modular-frame",
		ingredients =
		{
			{type = "item", name = "iron-stick", amount = 12},
			{type = "item", name = "iron-screw", amount = 6},
		},
		results = {{type="item", name="modular-frame", amount=1}},
		energy_required = 6.4,
	},
	{
		type = "recipe",
		name = "spark-cube",
		ingredients =
		{
			{type = "item", name = "modular-frame", amount = 1},
			{type = "item", name = "spark-plug", amount = 6},
			{type = "item", name = "bloodcrete", amount = 2},
		},
		results = {{type="item", name="spark-cube", amount=1}},
		energy_required = 5,
	},
	{
		type = "recipe",
		name = "cooked-rice",
		category = "chemistry",
		energy_required = 1200,
		ingredients =
		{
			{type = "item", name = "raw-rice", amount = 3},
			{type = "fluid", name = "water", amount = 2}
		},
		results =
		{
			{type = "item", name = "cooked-rice", amount = 3}
		},
		allow_productivity = false,
		crafting_machine_tint =
		{
			primary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000}, -- #fefeffff
			secondary = {r = 0.771, g = 0.771, b = 0.771, a = 1.000}, -- #c4c4c4ff
			tertiary = {r = 0.768, g = 0.665, b = 0.762, a = 1.000}, -- #c3a9c2ff
			quaternary = {r = 0.000, g = 0.000, b = 0.000, a = 1.000}, -- #000000ff
		}
	},
	{
		type = "recipe",
		name = "goodra",
		category = "organic",
		subgroup = "agriculture-processes",
		allow_productivity = true,
		energy_required = 4,
		ingredients = {{type="fluid", name="nutrient-paste", amount=100},{type="fluid", name="blood", amount=75},{type = "item", name = "paldium-ore", amount = 7}},
		results = {{type="item", name="goodra", amount=1}},
		crafting_machine_tint =
		{
			primary = {r = 0.8, g = 0.9, b = 1, a = 1.000},
			secondary = {r = 0.8, g = 0.2, b = 0.0, a = 1.000},
		}
	},
	{
		type = "recipe",
		name = "goodra-cum",
		energy_required = 3.5,
		category = "cumming",
		icon = "__JMod2__/icons/cum.png",
		subgroup = "raw-material",
		order = "a[organic]-a[cum]",
		auto_recycle = false,
		ingredients =
		{
			{type = "item", name = "fox", amount = 1}
		},
		results = {
			{type = "fluid", name = "cum", amount = 75},
			{type = "item", name = "goodra-pellet", amount = 3}
		}
	},
	{
		type = "recipe",
		name = "processes-goodra-pellet",
		energy_required = 2.5,
		category = "crafting-with-fluid",
		icon = "__JMod2__/icons/media/rim/bone-1.png",
		subgroup = "raw-material",
		order = "a[organic]-a[goodra-pellet]",
		auto_recycle = false,
		ingredients =
		{
			{type = "item", name = "goodra-pellet", amount = 2}
		},
		results = {
			{type = "item", name = "bone", amount = 5},
			{type = "fluid", name = "sewage", amount = 25}
		}
	},
	{
		type = "recipe",
		name = "blue-ornament",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "gift", amount = 1}
		},
		results = {{type="item", name="blue-ornament", amount=2}},
		allow_productivity = true,
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "red-ornament",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "gift", amount = 1}
		},
		results = {{type="item", name="red-ornament", amount=1}},
		allow_productivity = true,
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "copper-ornament",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-ornament-1]",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/copper-ornament.png",
		ingredients =
		{
			{type = "fluid", name = "molten-copper", amount = 20, fluidbox_multiplier = 10},
			{type = "item", name = "red-ornament", amount = 2},
		},
		energy_required = 12,
		results = {{type = "item", name = "copper-ornament", amount = 1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "iron-ornament",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-ornament-2]",
		icon = "__JMod2__/icons/media/satisfactory/ficsmas/iron-ornament.png",
		ingredients =
		{
			{type = "fluid", name = "molten-iron", amount = 30, fluidbox_multiplier = 10},
			{type = "item", name = "blue-ornament", amount = 3},
		},
		energy_required = 12,
		results = {{type = "item", name = "iron-ornament", amount = 1}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "ornament-bundle",
		ingredients =
		{
			{type = "item", name = "copper-ornament", amount = 1},
			{type = "item", name = "iron-ornament", amount = 1},
		},
		results = {{type="item", name="ornament-bundle", amount=1}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "actual-snow",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "gift", amount = 5},
			{type = "fluid", name = "cum", amount = 80},
		},
		results = {{type="item", name="actual-snow", amount=2}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "bow",
		ingredients =
		{
			{type = "item", name = "gift", amount = 2},
		},
		results = {{type="item", name="bow", amount=1}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "candy-cane",
		ingredients =
		{
			{type = "item", name = "gift", amount = 3},
		},
		results = {{type="item", name="candy-cane", amount=1}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "tree-branch",
		ingredients =
		{
			{type = "item", name = "gift", amount = 1},
		},
		results = {{type="item", name="tree-branch", amount=1}},
		energy_required = 6,
	},
	{
		type = "recipe",
		name = "wreath",
		ingredients =
		{
			{type = "item", name = "tree-branch", amount = 15},
			{type = "item", name = "ornament-bundle", amount = 6},
		},
		results = {{type="item", name="wreath", amount=2}},
		energy_required = 60,
	},
	{
		type = "recipe",
		name = "wonder-star",
		ingredients =
		{
			{type = "item", name = "wreath", amount = 5},
			{type = "item", name = "candy-cane", amount = 20},
		},
		results = {{type="item", name="wonder-star", amount=1}},
		energy_required = 60,
	},
	{
		type = "recipe",
		name = "fallen-star",
		ingredients =
		{
			{type = "item", name = "wonder-star", amount = 1},
			{type = "item", name = "nanite-cluster", amount = 5}
		},
		results = {{type="item", name="fallen-star", amount=3}},
		energy_required = 15,
	},
	{
		type = "recipe",
		name = "snowball",
		ingredients =
		{
			{type = "item", name = "actual-snow", amount = 3},
		},
		results = {{type="item", name="snowball", amount=1}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "decoration",
		ingredients =
		{
			{type = "item", name = "wreath", amount = 1},
			{type = "item", name = "bow", amount = 1},
		},
		results = {{type="item", name="decoration", amount=1}},
		energy_required = 12,
	},
	{
		type = "recipe",
		name = "manifest-gift",
		ingredients ={},
		results = {{type="item", name="gift", amount=1}},
		energy_required = 4,
	},
	{
		type = "recipe",
		name = "fancy-firework",
		ingredients =
		{
			{type = "item", name = "tree-branch", amount = 4},
			{type = "item", name = "bow", amount = 3},
		},
		results = {{type="item", name="fancy-firework", amount=1}},
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "sparkly-firework",
		ingredients =
		{
			{type = "item", name = "tree-branch", amount = 3},
			{type = "item", name = "actual-snow", amount = 2},
		},
		results = {{type="item", name="sparkly-firework", amount=1}},
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "sweet-firework",
		ingredients =
		{
			{type = "item", name = "tree-branch", amount = 6},
			{type = "item", name = "candy-cane", amount = 3},
		},
		results = {{type="item", name="sweet-firework", amount=1}},
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "white-spice",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "red-spice", amount = 6},
			{type = "item", name = "blue-spice", amount = 3},
			{type = "item", name = "green-spice", amount = 2},
			{type = "fluid", name = "glitch", amount = 120},
		},
		results = {{type="item", name="white-spice", amount=1}},
		energy_required = 9.5,
	},
	{
		type = "recipe",
		name = "constructium",
		category = "kiln-smelting",
		ingredients =
		{
			{type = "item", name = "blueprint", amount = 1},
			{type = "item", name = "deconstruction-planner", amount = 1}
		},
		results = {{type="item", name="constructium", amount=3}},
		allow_productivity = true,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "blueprint",
		ingredients =
		{
			{type = "item", name = "constructium", amount = 1},
			{type = "item", name = "electronic-circuit", amount = 1},
		},
		results = {{type="item", name="blueprint", amount=1}},
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "deconstruction-planner",
		ingredients =
		{
			{type = "item", name = "constructium", amount = 1},
			{type = "item", name = "inverted-circuit", amount = 1},
		},
		results = {{type="item", name="deconstruction-planner", amount=1}},
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "energetic-graphite-from-coal",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "coal", amount = 2},
		},
		results = {{type="item", name="energetic-graphite", amount=1}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "energetic-graphite-from-oil",
		icon = "__JMod2__/icons/media/dsp/energetic-graphite.png",
		subgroup = "intermediate-product",
		category = "chemistry",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "refined-oil", amount = 25},
			{type = "fluid", name = "maraxsis-hydrogen", amount = 50},
		},
		results = {
			{type="item", name="energetic-graphite", amount=1},
			{type = "fluid", name = "maraxsis-hydrogen", amount = 75}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 4,
	},
	{
		type = "recipe",
		name = "refined-oil-processing",
		icon = "__JMod2__/icons/media/palworld/hq-pal-oil.png",
		subgroup = "fluid-recipes",
		category = "oil-processing",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "heavy-oil", amount = 25},
			{type = "fluid", name = "light-oil", amount = 45},
			{type = "fluid", name = "petroleum-gas", amount = 55}
		},
		results = {
			{type="fluid", name="refined-oil", amount=100},
			{type = "fluid", name = "maraxsis-hydrogen", amount = 50}
		},
		allow_productivity = true,
		energy_required = 4,
	},
	
	{
		type = "recipe",
		name = "electromagnetic-matrix",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "magnetic-coil", amount = 1},
			{type = "item", name = "electronic-circuit", amount = 1},
		},
		results = {{type="item", name="electromagnetic-matrix", amount=1}},
		allow_productivity = true,
		energy_required = 3,
	},
	{
		type = "recipe",
		name = "energy-matrix",
		category = "crafting-with-fluid",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "energetic-graphite", amount = 2},
			{type = "fluid", name = "maraxsis-hydrogen", amount = 50},
		},
		results = {{type="item", name="energy-matrix", amount=1}},
		allow_productivity = true,
		energy_required = 6,
	},
	{
		type = "recipe",
		name = "structure-matrix",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "diamond", amount = 1},
			{type = "item", name = "titanium-crystal", amount = 1},
		},
		results = {{type="item", name="structure-matrix", amount=1}},
		allow_productivity = true,
		energy_required = 8,
	},
	{
		type = "recipe",
		name = "information-matrix",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "fiber-optic-cable", amount = 1},
			{type = "item", name = "processing-unit", amount = 2},
		},
		results = {{type="item", name="information-matrix", amount=1}},
		allow_productivity = true,
		energy_required = 10,
	},
	{
		type = "recipe",
		name = "gravity-matrix",
		enabled = false,
		ingredients =
		{
			--{type = "item", name = "gravity-lens", amount = 1},
			{type = "item", name = "quantum-processor", amount = 1},
		},
		results = {{type="item", name="gravity-matrix", amount=2}},
		allow_productivity = true,
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "universe-matrix",
		category = "crafting-with-fluid",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "electromagnetic-matrix", amount = 1},
			{type = "item", name = "energy-matrix", amount = 1},
			{type = "item", name = "structure-matrix", amount = 1},
			{type = "item", name = "information-matrix", amount = 1},
			{type = "item", name = "gravity-matrix", amount = 1},
			{type = "fluid", name = "antimatter", amount = 25},
		},
		results = {{type="item", name="universe-matrix", amount=1}},
		allow_productivity = true,
		energy_required = 15,
	},
	{
		type = "recipe",
		name = "polymer",
		category = "chemistry",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "refined-oil", amount = 50},
		},
		results = {{type="item", name="polymer", amount=1}},
		allow_productivity = true,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "ore",
		ingredients =
		{
			{type = "item", name = "iron-ore", amount = 1},
			{type = "item", name = "copper-ore", amount = 1},
		},
		results = {{type="item", name="ore", amount=2}},
		allow_productivity = false,
		energy_required = 1.5,
	},
	{
		type = "recipe",
		name = "ingot",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "ore", amount = 2},
		},
		results = {{type="item", name="ingot", amount=1}},
		allow_productivity = true,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "refined-ingot",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "ingot", amount = 1},
			{type = "item", name = "coal", amount = 2},
		},
		results = {{type="item", name="refined-ingot", amount=1}},
		allow_productivity = true,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "pal-metal-ingot",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "ingot", amount = 2},
			{type = "item", name = "paldium-ore", amount = 2},
		},
		results = {{type="item", name="pal-metal-ingot", amount=1}},
		allow_productivity = true,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "magnet",
		category = "smelting",
		ingredients =
		{
			{type = "item", name = "refined-ingot", amount = 1},
		},
		results = {{type="item", name="magnet", amount=1}},
		allow_productivity = true,
		energy_required = 1.5,
	},
	{
		type = "recipe",
		name = "magnetic-coil",
		ingredients =
		{
			{type = "item", name = "magnet", amount = 2},
			{type = "item", name = "copper-stick", amount = 1},
		},
		results = {{type="item", name="magnetic-coil", amount=2}},
		allow_productivity = true,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "fat-to-oil",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "fat", amount = 50},
		},
		results = {
			{type = "fluid", name = "crude-oil", amount = 20}
		},
		allow_productivity = false,
		auto_recycle = false,
		energy_required = 3.75,
	},
	{
		type = "recipe",
		name = "organic-crystal",
		category = "chemistry",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "refined-oil", amount = 25},
			{type = "fluid", name = "water", amount = 25},
			{type = "item", name = "polymer", amount = 2}
		},
		results = {
			{type = "item", name = "organic-crystal", amount = 1}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 6,
	},
	{
		type = "recipe",
		name = "silicon-ore",
		category = "smelting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "stone", amount = 10},
		},
		results = {{type="item", name="silicon", amount=1}},
		allow_productivity = true,
		energy_required = 10,
	},
	{
		type = "recipe",
		name = "silicon-plate",
		category = "smelting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "silicon", amount = 2},
		},
		results = {{type="item", name="silicon-plate", amount=1}},
		allow_productivity = true,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "silicon-crystal",
		category = "smelting",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "silicon-plate", amount = 1},
		},
		results = {{type="item", name="silicon-crystal", amount=1}},
		allow_productivity = true,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "graphene",
		category = "chemistry",
		enabled = false,
		ingredients =
		{
			{type = "fluid", name = "sulfuric-acid", amount = 25},
			{type = "item", name = "energetic-graphite", amount = 3}
		},
		results = {
			{type = "item", name = "graphene", amount = 2}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3,
	},
	{
		type = "recipe",
		name = "fiber-optic-cable",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "carbon-nanotube", amount = 2},
			{type = "item", name = "silicon-crystal", amount = 2},
			{type = "item", name = "plastic-bar", amount = 1},
		},
		results = {
			{type = "item", name = "fiber-optic-cable", amount = 1}
		},
		allow_productivity = false,
		energy_required = 8,
	},
	{
		type = "recipe",
		name = "candy-wood",
		category="carpentry",
		ingredients =
		{
			{type = "item", name = "candy-cane", amount = 3},
		},
		results = {
			{type = "item", name = "candy-wood", amount = 1}
		},
		allow_productivity = true,
		energy_required = 2.25,
	},
	{
		type = "recipe",
		name = "semenite",
		category="crystalizing",
		ingredients =
		{
			{type = "fluid", name = "cum", amount = 500},
		},
		results = {
			{type = "item", name = "semenite", amount = 1}
		},
		allow_productivity = true,
		energy_required = 30,
	},
	{
		type = "recipe",
		name = "offwhite-lense",
		icon = "__JMod2__/icons/lense-offwhite.png",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "semenite", amount = 1},
			{type = "fluid", name = "lubricant", amount = 10},
		},
		results = {
			{type = "item", name = "offwhite-lense", amount = 1},
			{type = "fluid", name = "lubricant", amount = 5}
		},
		allow_productivity = false,
		energy_required = 15,
	},
	{
		type = "recipe",
		name = "press-iron-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "iron-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "iron-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "press-copper-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "copper-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "copper-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "press-steel-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "steel-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "steel-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "press-lithium-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "lithium-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "lithium-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "stone-shaft",
		ingredients =
		{
			{type = "item", name = "stone", amount = 2},
		},
		results = {
			{type = "item", name = "stone-shaft", amount = 8}
		},
		allow_productivity = true,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "stone-casing",
		ingredients =
		{
			{type = "item", name = "stone", amount = 1},
			{type = "item", name = "wood", amount = 4},
		},
		results = {
			{type = "item", name = "stone-casing", amount = 1}
		},
		allow_productivity = true,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "iron-cube",
		ingredients =
		{
			{type = "item", name = "iron-ingot", amount = 10},
		},
		results = {
			{type = "item", name = "iron-cube", amount = 1}
		},
		allow_productivity = false,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "iron-cube-decompress",
		ingredients =
		{
			{type = "item", name = "iron-cube", amount = 1},
		},
		results = {
			{type = "item", name = "iron-ingot", amount = 10}
		},
		allow_productivity = false,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "waterwheel",
		ingredients =
		{
			{type = "item", name = "stone-shaft", amount = 1},
			{type = "item", name = "lumber", amount = 8},
		},
		results = {
			{type = "item", name = "waterwheel", amount = 1}
		},
		allow_productivity = false,
		energy_required = 8,
	},
	{
		type = "recipe",
		name = "press",
		ingredients =
		{
			{type = "item", name = "stone-shaft", amount = 1},
			{type = "item", name = "stone-casing", amount = 1},
			{type = "item", name = "iron-cube", amount = 1},
		},
		results = {
			{type = "item", name = "press", amount = 1}
		},
		allow_productivity = false,
		energy_required = 8,
	},
	{
		type = "recipe",
		name = "treated-lumber",
		category="crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "lumber", amount = 5},
			{type = "fluid", name = "coal-creosote", amount = 25},
		},
		results = {
			{type = "item", name = "treated-lumber", amount = 5}
		},
		allow_productivity = false,
		energy_required = 2.5,
	},
	{
		type = "recipe",
		name = "gearshift",
		ingredients =
		{
			{type = "item", name = "copper-gear-wheel", amount = 2},
			{type = "item", name = "stone-casing", amount = 1},
			{type = "item", name = "redstone-dust", amount = 1},
		},
		results = {
			{type = "item", name = "gearshift", amount = 1}
		},
		allow_productivity = false,
		energy_required = 6.5,
	},
	{
		type = "recipe",
		name = "spice-processing",
		energy_required = 10,
		enabled = true,
		auto_recycle = false,
		category = "centrifuging",
		ingredients = {{type = "item", name = "spice", amount = 5}},
		icon = "__JMod2__/icons/media/big-pharma/powder.png",
		icon_size = 128,
		subgroup = "uranium-processing",
		order = "a[uranium-processing]-a[spice-processing]",
		results =
		{
			{
				type = "item",
				name = "red-spice",
				probability = 0.243,
				amount = 1
			},
			{
				type = "item",
				name = "yellow-spice",
				probability = 0.353,
				amount = 1
			},
			{
				type = "item",
				name = "blue-spice",
				probability = 0.20,
				amount = 1
			},
			{
				type = "item",
				name = "green-spice",
				probability = 0.097,
				amount = 1
			},
			{
				type = "item",
				name = "pink-spice",
				probability = 0.072,
				amount = 1
			},
			{
				type = "item",
				name = "purple-spice",
				probability = 0.035,
				amount = 1
			}
		},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "redstone-dust",
		category = "electromagnetics",
		ingredients =
		{
			{type = "item", name = "red-spice", amount = 1},
			{type = "item", name = "nanite-cluster", amount = 2}
		},
		results = {
			{type = "item", name = "redstone-dust", amount = 1}
		},
		allow_productivity = false,
		energy_required = 2.25,
	},
	{
		type = "recipe",
		name = "oil-refinery-invert",
		ingredients =
		{
			{type = "item", name = "oil-refinery", amount = 1}
		},
		results = {
			{type = "item", name = "oil-refinery-invert", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.1,
	},
	{
		type = "recipe",
		name = "oil-refinery-uninvert",
		ingredients =
		{
			{type = "item", name = "oil-refinery-invert", amount = 1}
		},
		results = {
			{type = "item", name = "oil-refinery", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.1,
	},
	{
		type = "recipe",
		name = "viscous-fluids",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "residual-goop", amount = 5},
		},
		results = {
			{type = "fluid", name = "viscous-fluids", amount = 5}
		},
		allow_productivity = false,
		energy_required = 0.6,
	},
	{
		type = "recipe",
		name = "living-slime",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "viscous-fluids", amount = 5},
		},
		results = {
			{type = "fluid", name = "living-slime", amount = 5}
		},
		allow_productivity = false,
		energy_required = 0.6,
	},
	{
		type = "recipe",
		name = "runaway-mould",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "living-slime", amount = 5},
		},
		results = {
			{type = "item", name = "runaway-mould", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.6,
	},
	{
		type = "recipe",
		name = "nanite-cluster",
		category = "electronics-or-assembling",
		ingredients =
		{
			{type = "item", name = "runaway-mould", amount = 5}
		},
		results = {
			{type = "item", name = "nanite-cluster", amount = 1}
		},
		allow_productivity = true,
		energy_required = 0.6,
	},
	{
		type = "recipe",
		name = "slimeball",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "fluid", name = "residual-goop", amount = 250},
		},
		results = {
			{type = "item", name = "slimeball", amount = 1}
		},
		allow_productivity = false,
		energy_required = 2.4,
	},
	{
		type = "recipe",
		name = "liquify-slimeball",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "slimeball", amount = 1}
		},
		results = {
			{type = "fluid", name = "residual-goop", amount = 250}
		},
		allow_productivity = false,
		energy_required = 2.4,
	},
	{
		type = "recipe",
		name = "scan-harmoniser",
		category = "electronics-or-assembling",
		ingredients =
		{
			{type = "item", name = "radiant-shard", amount = 1},
			{type = "item", name = "advanced-circuit", amount = 1},
			{type = "item", name = "runaway-mould", amount = 100}
		},
		results = {
			{type = "item", name = "scan-harmoniser", amount = 1}
		},
		allow_productivity = false,
		energy_required = 5,
	},
	{
		type = "recipe",
		name = "wulfrum-battery",
		category = "electronics-or-assembling",
		ingredients =
		{
			{type = "item", name = "energy-core", amount = 1},
			{type = "item", name = "wulfrum-scrap", amount = 5}
		},
		results = {
			{type = "item", name = "wulfrum-battery", amount = 1}
		},
		allow_productivity = true,
		energy_required = 1.4,
	},
	{
		type = "recipe",
		name = "wulfrum-battery-2",
		category = "electronics-or-assembling",
		ingredients =
		{
			{type = "item", name = "battery", amount = 2},
			{type = "item", name = "wulfrum-scrap", amount = 5}
		},
		results = {
			{type = "item", name = "wulfrum-battery", amount = 1}
		},
		allow_productivity = true,
		energy_required = 1.4,
	},
	{
		type = "recipe",
		name = "slimeball-from-small",
		ingredients =
		{
			{type = "item", name = "small-slimeball", amount = 5},
		},
		results = {
			{type = "item", name = "slimeball", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "slimeball-to-small",
		ingredients =
		{
			{type = "item", name = "slimeball", amount = 1},
		},
		results = {
			{type = "item", name = "small-slimeball", amount = 5}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "gold-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "gold-ore", amount = 3},
		},
		results = {
			{type = "item", name = "gold-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-gold-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "gold-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "gold-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "copper-to-iron-coin",
		ingredients =
		{
			{type = "item", name = "copper-coin", amount = 100},
		},
		results = {
			{type = "item", name = "iron-coin", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "iron-to-gold-coin",
		ingredients =
		{
			{type = "item", name = "iron-coin", amount = 100},
		},
		results = {
			{type = "item", name = "gold-coin", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "gold-to-uranium-coin",
		ingredients =
		{
			{type = "item", name = "gold-coin", amount = 100},
		},
		results = {
			{type = "item", name = "uranium-coin", amount = 1}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "uranium-to-gold-coin",
		ingredients =
		{
			{type = "item", name = "uranium-coin", amount = 1},
		},
		results = {
			{type = "item", name = "gold-coin", amount = 100}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "gold-to-iron-coin",
		ingredients =
		{
			{type = "item", name = "gold-coin", amount = 1},
		},
		results = {
			{type = "item", name = "iron-coin", amount = 100}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "iron-to-copper-coin",
		ingredients =
		{
			{type = "item", name = "iron-coin", amount = 1},
		},
		results = {
			{type = "item", name = "copper-coin", amount = 100}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "explosive-fish-recycling",
		icons = {
			  {
				icon = "__quality__/graphics/icons/recycling.png"
			  },
			  {
				icon = "__JMod2__/icons/media/terraria/explosive-fish.png",
				scale = 0.4
			  },
			  {
				icon = "__quality__/graphics/icons/recycling-top.png"
			  }
		},
		category = "recycling",
		subgroup = "intermediate-product",
		order = "a[basic-intermediates]-a[explosive-fish]",
		enabled = true,
		auto_recycle = false,
		energy_required = 0.2,
		ingredients = {{type = "item", name = "explosive-fish", amount = 1}},
		results =
		{
		  {type = "item", name = "raw-fish",        amount = 1, probability = 0.75, show_details_in_recipe_tooltip = false},
		  {type = "item", name = "explosives",             amount = 1, probability = 0.50, show_details_in_recipe_tooltip = false},
		}
	},
	{
		type = "recipe",
		name = "mana-star",
		ingredients =
		{
			{type = "item", name = "fallen-star", amount = 5},
		},
		results = {
			{type = "item", name = "mana-star", amount = 1}
		},
		allow_productivity = true,
		energy_required = 1.5,
	},
	{
		type = "recipe",
		name = "bottle",
		ingredients =
		{
			{type = "item", name = "glass", amount = 1},
		},
		results = {
			{type = "item", name = "bottle", amount = 2}
		},
		allow_productivity = true,
		energy_required = 2,
	},
	{
		type = "recipe",
		name = "bottled-water",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "bottle", amount = 1},
			{type = "fluid", name = "water", amount = 25}
		},
		results = {
			{type = "item", name = "bottled-water", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1.75,
	},
	{
		type = "recipe",
		name = "unbottled-water",
		category = "crafting-with-fluid",
		icons = {
			{icon = "__JMod2__/icons/media/terraria/bottle-c.png", tint={r=0.094,g=0.565,b=0.647,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle-c-overlay.png", tint={r=0.655,g=0.957,b=1,a=1}},
			{icon = "__JMod2__/icons/media/terraria/bottle.png"}
		},
		subgroup = "raw-material",
		order = "a[smelting]-a[bottle-water-2]",
		ingredients =
		{
			{type = "item", name = "bottled-water", amount = 1}
		},
		results = {
			{type = "item", name = "bottle", amount = 1},
			{type = "fluid", name = "water", amount = 25}
		},
		allow_productivity = false,
		energy_required = 1.75,
	},
	{
		type = "recipe",
		name = "bottled-star",
		ingredients =
		{
			{type = "item", name = "bottle", amount = 1},
			{type = "item", name = "fallen-star", amount = 1}
		},
		results = {
			{type = "item", name = "bottled-star", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1.75,
	},
	{
		type = "recipe",
		name = "unbottled-star",
		icon = "__JMod2__/icons/media/terraria/mana-star.png",
		subgroup = "raw-material",
		order = "a[smelting]-a[bottle-star2]",
		ingredients =
		{
			{type = "item", name = "bottled-star", amount = 1}
		},
		results = {
			{type = "item", name = "bottle", amount = 1},
			{type = "item", name = "fallen-star", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1.75,
	},
	{
		type = "recipe",
		name = "silver-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "silver-ore", amount = 3},
		},
		results = {
			{type = "item", name = "silver-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-silver-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "silver-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "silver-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "platinum-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "platinum-ore", amount = 1},
		},
		results = {
			{type = "item", name = "platinum-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-platinum-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "platinum-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "platinum-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "lead-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "lead-ore", amount = 1},
		},
		results = {
			{type = "item", name = "lead-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-lead-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "lead-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "lead-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "tin-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "tin-ore", amount = 1},
		},
		results = {
			{type = "item", name = "tin-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-tin-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "tin-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "tin-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "meteorite-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "meteorite-ore", amount = 3},
		},
		results = {
			{type = "item", name = "meteorite-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-meteorite-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "meteorite-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "meteorite-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "crimtane-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "crimtane-ore", amount = 3},
		},
		results = {
			{type = "item", name = "crimtane-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-crimtane-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "crimtane-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "crimtane-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "demonite-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "demonite-ore", amount = 3},
		},
		results = {
			{type = "item", name = "demonite-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-demonite-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "demonite-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "demonite-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "hellstone-ingot",
		category="smelting",
		ingredients =
		{
			{type = "item", name = "hellstone-ore", amount = 3},
		},
		results = {
			{type = "item", name = "hellstone-ingot", amount = 1}
		},
		allow_productivity = true,
		energy_required = 3.2,
	},
	{
		type = "recipe",
		name = "press-hellstone-ingot",
		category="pressing",
		ingredients =
		{
			{type = "item", name = "hellstone-ingot", amount = 1},
		},
		results = {
			{type = "item", name = "hellstone-plate", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1,
	},
	{
		type = "recipe",
		name = "musket-ball-meteor",
		ingredients =
		{
			{type = "item", name = "musket-ball", amount = 70},
			{type = "item", name = "meteorite-plate", amount = 1},
		},
		results = {
			{type = "item", name = "musket-ball-meteor", amount = 70}
		},
		allow_productivity = false,
		energy_required = 2.5,
	},
	{
		type = "recipe",
		name = "musket-ball-silver",
		ingredients =
		{
			{type = "item", name = "musket-ball", amount = 70},
			{type = "item", name = "silver-plate", amount = 1},
		},
		results = {
			{type = "item", name = "musket-ball-silver", amount = 70}
		},
		allow_productivity = false,
		energy_required = 2.5,
	},
	{
		type = "recipe",
		name = "ionized-cobalt-from-marrow-bulb",
		category="organic-or-chemistry",
		ingredients =
		{
			{type = "item", name = "marrow-bulb", amount = 1},
			{type = "fluid", name = "oxygen", amount = 10},
		},
		results = {
			{type = "item", name = "ionized-cobalt", amount = 2}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3.6,
	},
	{
		type = "recipe",
		name = "oxygen",
		category="chemistry",
		ingredients = {},
		results = {
			{type = "fluid", name = "oxygen", amount = 5}
		},
		allow_productivity = false,
		energy_required = 0.5,
	},
	{
		type = "recipe",
		name = "ionized-cobalt",
		category="chemistry",
		ingredients =
		{
			{type = "item", name = "cobalt-ore", amount = 2},
		},
		results = {
			{type = "item", name = "ionized-cobalt", amount = 1}
		},
		allow_productivity = false,
		auto_recycle = false,
		energy_required = 3.6,
	},
	{
		type = "recipe",
		name = "cobalt",
		category="chemistry",
		ingredients =
		{
			{type = "item", name = "ionized-cobalt", amount = 1},
		},
		results = {
			{type = "item", name = "cobalt-ore", amount = 2}
		},
		allow_productivity = false,
		auto_recycle = false,
		energy_required = 1.2,
	},
	{
		type = "recipe",
		name = "pyrite",
		category="chemistry",
		ingredients =
		{
			{type = "item", name = "gold-ore", amount = 1},
			{type = "fluid", name = "oxygen", amount = 10},
		},
		results = {
			{type = "item", name = "pyrite", amount = 2}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3.6,
	},
	{
		type = "recipe",
		name = "pure-iron",
		category="chemistry",
		ingredients =
		{
			{type = "item", name = "iron-ore", amount = 1},
		},
		results = {
			{type = "item", name = "pure-iron", amount = 1}
		},
		allow_productivity = false,
		energy_required = 1.2,
	},
	{
		type = "recipe",
		name = "lemmium",
		category="kiln-smelting",
		ingredients =
		{
			{type = "item", name = "uranium-238", amount = 5},
			{type = "item", name = "pure-iron", amount = 10}
		},
		results = {
			{type = "item", name = "lemmium", amount = 1}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 9,
	},
	{
		type = "recipe",
		name = "dirty-bronze",
		category="kiln-smelting",
		ingredients =
		{
			{type = "item", name = "pyrite", amount = 5},
			{type = "item", name = "pure-iron", amount = 10}
		},
		results = {
			{type = "item", name = "dirty-bronze", amount = 1}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 9,
	},
	{
		type = "recipe",
		name = "herox",
		category="kiln-smelting",
		icon = "__JMod2__/icons/media/nms/herox.png",
		subgroup = "raw-resource",
		order = "d[herox]",
		ingredients =
		{
			{type = "item", name = "ammonia-barrel", amount = 1},
			{type = "item", name = "ionized-cobalt", amount = 5}
		},
		results = {
			{type = "item", name = "herox", amount = 1},
			{type = "item", name = "barrel", amount = 1}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 9,
	},
	{
		type = "recipe",
		name = "geodesite",
		ingredients =
		{
			{type = "item", name = "dirty-bronze", amount = 5},
			{type = "item", name = "herox", amount = 5},
			{type = "item", name = "lemmium", amount = 5}
		},
		results = {
			{type = "item", name = "geodesite", amount = 1}
		},
		allow_productivity = true,
		energy_required = 18,
	},
	{
		type = "recipe",
		name = "fusion-ignitor",
		ingredients =
		{
			{type = "item", name = "geodesite", amount = 10},
			{type = "item", name = "quantum-processor", amount = 20},
			{type = "item", name = "fission-reactor-equipment", amount = 1}
		},
		results = {
			{type = "item", name = "fusion-ignitor", amount = 5}
		},
		allow_productivity = true,
		energy_required = 24,
	},
	{
		type = "recipe",
		name = "diamond",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "carbon", amount = 10}
		},
		results = {{type="item", name="diamond", amount=1}},
		allow_productivity = true,
		energy_required = 8,
	},
	{
		type = "recipe",
		name = "carbon-decomposition",
		category = "organic-or-chemistry",
		ingredients =
		{
			{type = "item", name = "carbon", amount = 1},
			{type = "item", name = "di-hydrogen", amount = 1}
		},
		results = {{type="fluid", name="sewage", amount=10}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 0.8,
	},
	{
		type = "recipe",
		name = "gold-ore-synthesis-1",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "sewage", amount = 10},
			{type = "fluid", name = "residual-goop", amount = 10}
		},
		results = {{type="item", name="gold-ore", amount=1}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 2.4,
	},
	{
		type = "recipe",
		name = "fox",
		energy_required = 3.5,
		category = "organic",
		subgroup = "agriculture-processes",
		order = "a[organic]-a[fox]",
		auto_recycle = false,
		ingredients =
		{
			{type = "item", name = "carbon", amount = 5},
			{type = "fluid", name = "blood", amount = 35},
			{type = "fluid", name = "living-slime", amount = 20},
		},
		results = {
			{type="item", name="fox", amount=1},
		}
	},
	{
		type = "recipe",
		name = "di-hydrogen",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "maraxsis-hydrogen", amount = 20}
		},
		results = {{type="item", name="di-hydrogen", amount=1}},
		allow_productivity = true,
		energy_required = 2.4,
	},
	{
		type = "recipe",
		name = "silver-from-herox",
		category = "chemistry",
		ingredients =
		{
			{type = "item", name = "herox", amount = 1},
			{type = "item", name = "nutroamine", amount = 25}
		},
		results = {{type="item", name="silver-ore", amount=25}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 5,
	},
	{
		type = "recipe",
		name = "silver-from-aronium",
		category = "chemistry",
		ingredients =
		{
			{type = "item", name = "aronium", amount = 1},
			{type = "item", name = "nutroamine", amount = 25}
		},
		results = {{type="item", name="silver-ore", amount=25}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 6,
	},
	{
		type = "recipe",
		name = "silver-from-dirty-bronze",
		category = "chemistry",
		ingredients =
		{
			{type = "item", name = "dirty-bronze", amount = 1},
			{type = "item", name = "nutroamine", amount = 25}
		},
		results = {{type="item", name="silver-ore", amount=25}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 6,
	},
	{
		type = "recipe",
		name = "paraffinium",
		category = "chemistry",
		ingredients =
		{
			{type = "item", name = "silver-ore", amount = 1},
			{type = "fluid", name = "oxygen", amount = 10}
		},
		results = {{type="item", name="paraffinium", amount=2}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3.6,
	},
	{
		type = "recipe",
		name = "aronium",
		category="kiln-smelting",
		ingredients =
		{
			{type = "item", name = "paraffinium", amount = 5},
			{type = "item", name = "ionized-cobalt", amount = 5}
		},
		results = {
			{type = "item", name = "aronium", amount = 1}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 9,
	},
	{
		type = "recipe",
		name = "methane",
		category="oil-processing",
		ingredients =
		{
			{type = "fluid", name = "nitrogen", amount = 30},
			{type = "fluid", name = "sulphurine", amount = 30},
			{type = "fluid", name = "radon", amount = 30}
		},
		results = {
			{type = "fluid", name = "methane", amount = 10}
		},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 1.6,
	},
	{
		type = "recipe",
		name = "metal-plating",
		category = "pressing",
		ingredients =
		{
			{type = "item", name = "ingot", amount = 10}
		},
		results = {{type="item", name="metal-plating", amount=1}},
		allow_productivity = true,
		energy_required = 3,
	},
	{
		type = "recipe",
		name = "refined-metal-plating",
		category = "pressing",
		ingredients =
		{
			{type = "item", name = "refined-ingot", amount = 10}
		},
		results = {{type="item", name="refined-metal-plating", amount=1}},
		allow_productivity = true,
		energy_required = 3,
	},
	{
		type = "recipe",
		name = "pal-metal-plating",
		category = "pressing",
		ingredients =
		{
			{type = "item", name = "pal-metal-ingot", amount = 10}
		},
		results = {{type="item", name="pal-metal-plating", amount=1}},
		allow_productivity = true,
		energy_required = 3,
	},
	{
		type = "recipe",
		name = "hydrogel",
		category = "organic-or-chemistry",
		ingredients =
		{
			{type = "fluid", name = "cum", amount = 100},
			{type = "fluid", name = "refined-oil", amount = 15}
		},
		results = {{type="item", name="hydrogel", amount=3}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 2.3,
	},
	{
		type = "recipe",
		name = "plastic-from-hydrogel",
		category = "cryogenics",
		ingredients =
		{
			{type = "item", name = "hydrogel", amount = 1},
		},
		results = {{type="item", name="plastic-bar", amount=1}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 1.15,
	},
	{
		type = "recipe",
		name = "lava-refining",
		icon = "__JMod2__/icons/media/minecraft/sheol-fire.png",
		subgroup = "fluid-recipes",
		category = "oil-processing",
		ingredients =
		{
			{type = "fluid", name = "lava", amount = 1000},
		},
		results = {
			{type="fluid", name="steam", amount=64000, temperature = 300},
			{type = "fluid", name = "sulfuric-acid", amount = 100},
			{type = "fluid", name = "sheol-fire", amount = 200}
		},
		allow_productivity = true,
		energy_required = 4,
	},
	{
		type = "recipe",
		name = "netherrack",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "sheol-fire", amount = 40},
			{type = "item", name = "stone", amount = 5}
		},
		results = {{type="item", name="netherrack", amount=5}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "crushed-netherrack",
		icon = "__JMod2__/icons/media/minecraft/crushed-netherrack.png",
		category = "crushing",
		subgroup="space-crushing",
		order = "b-a-a",
		auto_recycle = false,
		ingredients =
		{
			{type = "item", name = "netherrack", amount = 1},
		},
		energy_required = 1.2,
		results =
		{
			{type = "item", name = "crushed-netherrack", amount = 1},
			{type = "item", name = "netherite-scrap", amount = 1, probability = 0.0001}
		},
		allow_productivity = false,
		main_product =  "crushed-netherrack"
	},
	{
		type = "recipe",
		name = "soul-sand",
		category = "chemistry",
		ingredients =
		{
			{type = "fluid", name = "living-slime", amount = 150},
			{type = "item", name = "crushed-netherrack", amount = 3}
		},
		results = {{type="item", name="soul-sand", amount=2}},
		allow_productivity = true,
		auto_recycle = false,
		energy_required = 3.5,
	},
	{
		type = "recipe",
		name = "remnent",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[remnent]",
		icon = "__JMod2__/icons/media/fnaf/remnant.png",
		ingredients =
		{
			{type = "fluid", name = "molten-iron", amount = 50, fluidbox_multiplier = 10},
			{type="item", name="soul-sand", amount=2}
		},
		energy_required = 3.2,
		allow_decomposition = false,
		results = {{type = "fluid", name = "remnent", amount = 50}},
		allow_productivity = false
	},
	{
		type = "recipe",
		name = "power-waster",
		ingredients =
		{
			{type = "item", name = "inverted-circuit", amount = 10},
			{type = "item", name = "modular-frame", amount = 1}
		},
		results = {{type="item", name="power-waster", amount=5}},
		allow_productivity = false,
		energy_required = 5,
	},
	{
		type = "recipe",
		name = "molten-gold",
		icon = "__JMod2__/icons/molten/gold.png",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "a[melting]-b[molten-gold]",
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		ingredients =
		{
			{type = "item", name = "gold-ore", amount = 50},
			{type = "item", name = "calcite", amount = 1},
		},
		energy_required = 32,
		results =
		{
			{type = "fluid", name = "molten-gold", amount = 500},
		},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product =  "molten-gold"
	},
	{
		type = "recipe",
		name = "casting-gold",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-gold]",
		icon = "__JMod2__/icons/ingots/gold.png",
		ingredients =
		{
			{type = "fluid", name = "molten-gold", amount = 20, fluidbox_multiplier = 10},
		},
		energy_required = 3.2,
		allow_decomposition = false,
		results = {{type = "item", name = "gold-ingot", amount = 2}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "netherite",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[melting]-a[molten-netherite]",
		icon = "__JMod2__/icons/molten/netherite.png",
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		ingredients =
		{
			{type = "item", name = "netherite-scrap", amount = 4},
			{type = "fluid", name = "molten-gold", amount = 40, fluidbox_multiplier = 10},
		},
		energy_required = 6.6,
		allow_decomposition = false,
		results = {{type = "fluid", name = "molten-netherite", amount = 10}},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product =  "molten-netherite"
	},
	{
		type = "recipe",
		name = "casting-netherite",
		category = "metallurgy",
		subgroup = "vulcanus-processes",
		order = "b[casting]-a[casting-netherite]",
		icon = "__JMod2__/icons/ingots/netherite.png",
		ingredients =
		{
			{type = "fluid", name = "molten-netherite", amount = 20, fluidbox_multiplier = 10},
		},
		energy_required = 3.2,
		allow_decomposition = false,
		results = {{type = "item", name = "netherite-ingot", amount = 2}},
		allow_productivity = true
	},
	{
		type = "recipe",
		name = "radiant-shard",
		category = "crystalizing",
		ingredients =
		{
			{type = "fluid", name = "glitch", amount = 25},
			{type = "item", name = "resin", amount = 5}
		},
		results = {
			{type = "item", name = "radiant-shard", amount = 1}
		},
		allow_productivity = true,
		energy_required = 10,
	},
	{
		type = "recipe",
		name = "gravitino-ball",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "radiant-shard", amount = 5},
			{type = "fluid", name = "molten-gold", amount = 10},
			{type = "fluid", name = "viscous-fluids", amount = 5}
		},
		results = {
			{type = "item", name = "gravitino-ball", amount = 1}
		},
		allow_productivity = true,
		energy_required = 18,
	},
	{
		type = "recipe",
		name = "crystalizer",
		ingredients =
		{
			{type = "item", name = "quartz-crystal", amount = 10},
			{type = "item", name = "plasteel-plate", amount = 15},
			{type = "item", name = "computer", amount = 2},
			{type = "item", name = "nanite-cluster", amount = 50}
		},
		results = {
			{type = "item", name = "crystalizer", amount = 1}
		},
		energy_required = 35,
	},
	{
		type = "recipe",
		name = "paper-pulp",
		category = "crafting-with-fluid",
		ingredients =
		{
			{type = "item", name = "wood", amount = 1},
			{type = "fluid", name = "water", amount = 25},
		},
		results = {
			{type = "item", name = "paper-pulp", amount = 3}
		},
		energy_required = 4,
	},
	{
		type = "recipe",
		name = "paper",
		category = "pressing",
		ingredients =
		{
			{type = "item", name = "paper-pulp", amount = 2},
		},
		results = {
			{type = "item", name = "paper", amount = 1}
		},
		energy_required = 1,
	},
    {
		type = "recipe",
		name = "pkmn-gym",
		ingredients = {
            {type = "item", name = "lumber", amount = 8},
            {type = "item", name = "stone-brick", amount = 12},
            {type = "item", name = "small-lamp", amount = 4},
            {type = "item", name = "pkmn-pokeball", amount = 6}
        },
		results = {
            {type = "item", name = "pkmn-gym", amount = 1}
        },
	},
    {
		type = "recipe",
		name = "pkmn-pokeball",
		ingredients = {
            {type = "item", name = "lumber", amount = 2},
            {type = "item", name = "nanite-cluster", amount = 5}
        },
		results = {
            {type = "item", name = "pkmn-pokeball", amount = 1}
        },
	},
    {
		type = "recipe",
		name = "pkmn-pokedex",
		ingredients = {
            {type = "item", name = "plastic-bar", amount = 2}, 
            {type = "item", name = "nanite-cluster", amount = 5}, 
            {type = "item", name = "advanced-circuit", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-pokedex", amount = 1}
        }
	},
    {
		type = "recipe",
		name = "pkmn-trainer",
        category = "crafting-with-fluid",
		ingredients = {
            {type = "item", name = "pkmn-pokeball", amount = 6},
            {type = "item", name = "pkmn-pokedex", amount = 1},
            {type = "fluid", name = "remnent", amount = 90}
        },
		results = {
            {type = "item", name = "pkmn-trainer", amount = 1}
        }
	},
    {
		type = "recipe",
		name = "pkmn-badge-boulder",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
        },
        results = {
            {type = "item", name = "pkmn-badge-boulder", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-cascade",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-boulder", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-cascade", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-thunder",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-cascade", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-thunder", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-rainbow",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-thunder", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-rainbow", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-soul",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-rainbow", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-soul", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-marsh",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-soul", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-marsh", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-volcano",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-marsh", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-volcano", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "pkmn-badge-earth",
		category = "pkmn-badge",
		ingredients = {
            {type = "item", name = "pkmn-trainer", amount = 1},
            {type = "item", name = "pkmn-badge-volcano", amount = 1}
        },
		results = {
            {type = "item", name = "pkmn-badge-earth", amount = 1}
        },
		energy_required = 60
	},
    {
		type = "recipe",
		name = "juice-booster",
		ingredients = {
            {type = "item", name = "harvest", amount = 25}, --Based on price on 'Master' difficulty (250)
            {type = "item", name = "glass", amount = 1}
        },
		results = {
            {type = "item", name = "juice-booster", amount = 1}
        },
	},
    {
		type = "recipe",
		name = "rage-booster",
		ingredients = {
            {type = "item", name = "harvest", amount = 75}, --Based on price on 'Master' difficulty (750)
            {type = "item", name = "glass", amount = 1}
        },
		results = {
            {type = "item", name = "rage-booster", amount = 1}
        },
	},
    {
		type = "recipe",
		name = "living-glass",
        category = "crafting-with-fluid",
		ingredients = {
            {type = "item", name = "glass", amount = 5},
            {type="fluid", name="lubricant", amount=50} --boosted from 10 in JMod 1.0
        },
		results = {
            {type = "item", name = "living-glass", amount = 1}
        },
	},
	{
		type = "recipe",
		name = "rim-paste-grinder",
		enabled = false,
		ingredients =
		{
			{type = "item", name = "electric-engine-unit", amount = 4},
			{type = "item", name = "modular-frame", amount = 5},
			{type = "item", name = "computer", amount = 2},
			{type = "item", name = "copper-gear-wheel", amount = 10}
		},
		results = {
			{type = "item", name = "rim-paste-grinder", amount = 1}
		}
	}
})
