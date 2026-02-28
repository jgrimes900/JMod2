data:extend(
{
	{
		type = "technology",
		name = "electromagnetic-matrix",
		icon = "__JMod2__/icons/tech/electromagnetic-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "electromagnetic-matrix"
			}
		},
		prerequisites = {"automation-science-pack"},
		unit =
		{
			count = 20,
			ingredients = {{"automation-science-pack", 1}},
			time = 10
		}
	},
	{
		type = "technology",
		name = "energy-matrix",
		icon = "__JMod2__/icons/tech/energy-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "energy-matrix"
			}
		},
		prerequisites = {"electromagnetic-matrix","alt-oil"},
		unit =
		{
			count = 200,
			ingredients = {{"electromagnetic-matrix", 1}},
			time = 30
		}
	},
	{
		type = "technology",
		name = "structure-matrix",
		icon = "__JMod2__/icons/tech/structure-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "structure-matrix"
			}
		},
		prerequisites = {"energy-matrix","crystals","titanium-crystal"},
		unit =
		{
			count = 800,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1},
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "information-matrix",
		icon = "__JMod2__/icons/tech/information-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "information-matrix"
			}
		},
		prerequisites = {"energy-matrix","fiber-optic"},
		unit =
		{
			count = 800,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1},
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "gravity-matrix",
		icon = "__JMod2__/icons/tech/gravity-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "gravity-matrix"
			}
		},
		prerequisites = {"structure-matrix","quantum-processor"},
		unit =
		{
			count = 1600,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1},
				{"structure-matrix", 1},
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "universe-matrix",
		icon = "__JMod2__/icons/tech/universe-matrix.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "universe-matrix"
			}
		},
		prerequisites = {"gravity-matrix","information-matrix"},
		unit =
		{
			count = 2000,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1},
				{"structure-matrix", 1},
				{"information-matrix", 1},
				{"gravity-matrix", 1},
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "matrix-productivity",
		icons = util.technology_icon_constant_recipe_productivity("__JMod2__/icons/tech/matrix-productivity.png"),
		icon_size = 256,
		effects =
		{
			{
				type = "change-recipe-productivity",
				recipe = "electromagnetic-matrix",
				change = 0.1
			},
			{
				type = "change-recipe-productivity",
				recipe = "energy-matrix",
				change = 0.1
			},
			{
				type = "change-recipe-productivity",
				recipe = "structure-matrix",
				change = 0.1
			},
			{
				type = "change-recipe-productivity",
				recipe = "information-matrix",
				change = 0.1
			},
			{
				type = "change-recipe-productivity",
				recipe = "gravity-matrix",
				change = 0.1
			},
			{
				type = "change-recipe-productivity",
				recipe = "universe-matrix",
				change = 0.1
			}
		},
		prerequisites = {"universe-matrix"},
		unit =
		{
			count_formula = "1.5^L*2000",
			ingredients =
			{
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1},
				{"structure-matrix", 1},
				{"information-matrix", 1},
				{"gravity-matrix", 1},
				{"universe-matrix", 1},
			},
			time = 60
		},
		max_level = "infinite",
		upgrade = true
	},
	{
		type = "technology",
		name = "graphene",
		icon = "__JMod2__/icons/tech/graphene.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "graphene"
			},
		},
		prerequisites = {"alt-oil","sulfur-processing"},
		unit =
		{
			count = 400,
			ingredients = {{"electromagnetic-matrix", 1}},
			time = 30
		}
	},
	{
		type = "technology",
		name = "alt-oil",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "refined-oil-processing"
			},
			{
				type = "unlock-recipe",
				recipe = "energetic-graphite-from-oil"
			}
		},
		prerequisites = {"electromagnetic-matrix","oil-processing"},
		unit =
		{
			count = 100,
			ingredients = {{"electromagnetic-matrix", 1}},
			time = 30
		}
	},
	{
		type = "technology",
		name = "polymer",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "organic-crystal"
			},
			{
				type = "unlock-recipe",
				recipe = "polymer"
			}
		},
		prerequisites = {"alt-oil"},
		unit =
		{
			count = 400,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "titanium-crystal",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "titanium-crystal"
			}
		},
		prerequisites = {"polymer"},--, "muluna-anorthite-processing"},
		unit =
		{
			count = 600,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "smelting-purification",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "silicon-ore"
			},
			{
				type = "unlock-recipe",
				recipe = "silicon-plate"
			},
			{
				type = "unlock-recipe",
				recipe = "energetic-graphite-from-coal"
			}
		},
		prerequisites = {"electromagnetic-matrix"},
		unit =
		{
			count = 100,
			ingredients = {
				{"electromagnetic-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "crystals",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "silicon-crystal"
			},
			{
				type = "unlock-recipe",
				recipe = "diamond"
			}
		},
		prerequisites = {"smelting-purification","energy-matrix"},
		unit =
		{
			count = 500,
			ingredients = {
				{"electromagnetic-matrix", 1},
				{"energy-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "carbon-nanotube",
		icon = "__JMod2__/icons/tech/carbon-nanotubes-1.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "carbon-nanotube"
			}
		},
		prerequisites = {"graphene","structure-matrix"},
		unit =
		{
			count = 150,
			ingredients = {
				{"energy-matrix", 4},
				{"structure-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "fiber-optic",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "fiber-optic-cable"
			}
		},
		prerequisites = {"carbon-nanotube","crystals","plastics"},
		unit =
		{
			count = 200,
			ingredients = {
				{"electromagnetic-matrix", 4},
				{"energy-matrix", 4},
				{"structure-matrix", 1}
			},
			time = 30
		}
	},
	{
		type = "technology",
		name = "blood-vitrification",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "bloodstone"
			},
			{
				type = "unlock-recipe",
				recipe = "bloodcrete"
			}
		},
		prerequisites = {"fluid-handling"},
		unit =
		{
			count = 75,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1}},
			time = 15
		}
	},
	{
		type = "technology",
		name = "organics-crusher",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "rim-paste-grinder"
			}
		},
		prerequisites = {"fluid-handling"},
		unit =
		{
			count = 100,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1}
			},
			time = 15
		}
	},
	{
		type = "technology",
		name = "gleba-organics-crushing",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "nutrient-paste-from-jellynut"
			},
			{
				type = "unlock-recipe",
				recipe = "nutrient-paste-from-yumako"
			},
			{
				type = "unlock-recipe",
				recipe = "nutrient-paste-meal"
			}
		},
		prerequisites = {"organics-crusher", "agricultural-science-pack"},
		unit =
		{
			count = 175,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"space-science-pack", 1},
				{"agricultural-science-pack", 1}
			},
			time = 15
		}
	},
	{
		type = "technology",
		name = "nauvis-organics-crushing",
		icon = "__JMod2__/icons/tech/missing.png",
		icon_size = 256,
		effects =
		{
			{
				type = "unlock-recipe",
				recipe = "blood-from-eggs"
			},
			{
				type = "unlock-recipe",
				recipe = "nutrient-paste-from-eggs"
			},
			{
				type = "unlock-recipe",
				recipe = "nutrient-paste-meal"
			}
		},
		prerequisites = {"organics-crusher", "captivity"},
		unit =
		{
			count = 500,
			ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"space-science-pack", 1},
				{"agricultural-science-pack", 1}
			},
			time = 15
		}
	},
})