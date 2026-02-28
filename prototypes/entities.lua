local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")
local leaf_sound_trigger =
{
  {
    type = "play-sound",
    sound = leaf_sound,
    damage_type_filters = "fire"
  }
}
local seconds = 60
local minutes = 60*seconds

local plant_emissions = { pollution = -0.001 }
local plant_harvest_emissions = { spores = 15 }
local plant_flags = {"placeable-neutral", "placeable-off-grid", "breaths-air"}

function make_4way_animation_from_spritesheet(animation)
  local function make_animation_layer(idx, anim)
    local frame_count = anim.frame_count or 1
    local start_frame = frame_count * idx
    local x = 0
    local y = 0
    if anim.line_length then
      y = anim.height * math.floor(start_frame / (anim.line_length or 1))
      if anim.line_length > frame_count then
        error("single line must not contain animations for multiple directions when line_lenght is specified: " .. anim.filename)
      end
    else
      x = idx * anim.width
    end
    return
    {
      filename = anim.filename,
      priority = anim.priority or "high",
      flags = anim.flags,
      x = x,
      y = y,
      width = anim.width,
      height = anim.height,
      frame_count = anim.frame_count,
      line_length = anim.line_length,
      repeat_count = anim.repeat_count,
      shift = anim.shift,
      draw_as_shadow = anim.draw_as_shadow,
      draw_as_glow = anim.draw_as_glow,
      draw_as_light = anim.draw_as_light,
      apply_runtime_tint = anim.apply_runtime_tint,
      tint_as_overlay = anim.tint_as_overlay or false,
      animation_speed = anim.animation_speed,
      scale = anim.scale or 1,
      tint = anim.tint,
      blend_mode = anim.blend_mode,
      load_in_minimal_mode = anim.load_in_minimal_mode,
      premul_alpha = anim.premul_alpha,
      generate_sdf = anim.generate_sdf
    }
  end

  local function make_animation(idx)
    if animation.layers then
      local tab = { layers = {} }
      for k,v in ipairs(animation.layers) do
        table.insert(tab.layers, make_animation_layer(idx, v))
      end
      return tab
    else
      return make_animation_layer(idx, animation)
    end
  end

  return
  {
    north = make_animation(0),
    east = make_animation(1),
    south = make_animation(2),
    west = make_animation(3)
  }
end

data:extend({
  {
	type = "recipe-category",
	name = "computing"
  },
  {
    type = "assembling-machine",
    name = "super-computer",
    icon = "__JMod2__/icons/super-computer.png",
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "super-computer"},
    fast_replaceable_group = "super-computer",
    max_health = 300,
    corpse = "chemical-plant-remnants",
    dying_explosion = "chemical-plant-explosion",
    icon_draw_specification = {shift = {0, -0.3}},
    collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
    selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.4,
    module_slots = 3,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},

    graphics_set =
    {
      animation =
      {
        layers =
        {
          {
            filename = "__JMod2__/entity/super-computer/super-computer.png",
            priority = "high",
            width = 300,
            height = 314,
            shift = util.by_pixel(0, 0),
            scale = 0.5
          }
        }
      }
    },
    impact_category = "metal-large",
    open_sound = {filename = "__base__/sound/open-close/fluid-open.ogg", volume = 0.55},
    close_sound = {filename = "__base__/sound/open-close/fluid-close.ogg", volume = 0.54},
    working_sound =
    {
      sound = sound_variations("__base__/sound/chemical-plant", 3, 0.5),
      apparent_volume = 1.5,
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    crafting_speed = 1,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 3 }
    },
    energy_usage = "1250kW",
    crafting_categories = {"computing"},
    fluid_boxes =
    {
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections =
        {
          {
            flow_direction="output",
            direction = defines.direction.north,
            position = {-1, -2}
          }
        }
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections =
        {
          {
            flow_direction = "input",
            direction = defines.direction.south,
            position = {-1, 2}
          }
        }
      }
    }
  },
  
    {
	type = "recipe-category",
	name = "pasting"
  },
  {
    type = "assembling-machine",
    name = "rim-paste-grinder",
    icon = "__JMod2__/icons/media/rim/paste-grinder.png",
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "rim-paste-grinder"},
    fast_replaceable_group = "rim-paste-grinder",
    max_health = 500,
    corpse = "chemical-plant-remnants",
    dying_explosion = "chemical-plant-explosion",
    icon_draw_specification = {shift = {0, -0.3}},
    collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.4,
    module_slots = 3,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},

    graphics_set =
    {
      animation =
      {
        layers =
        {
          {
            filename = "__JMod2__/entity/rim-paste-grinder/rim-paste-grinder.png",
            priority = "high",
            width = 384,
            height = 384,
			frame_count = 16,
            line_length = 4,
            shift = util.by_pixel(0, 0),
            scale = 0.25
          }
        }
      },
	  working_visualisations =
      {
        {
          apply_recipe_tint = "primary",
		  animation =
		  {
		    filename = "__JMod2__/entity/rim-paste-grinder/rim-paste-grinder-c.png",
            priority = "high",
            width = 384,
            height = 384,
			frame_count = 16,
            line_length = 4,
            shift = util.by_pixel(0, 0),
            scale = 0.25
		  }
		}
	  }
    },
    impact_category = "metal-large",
    open_sound = {filename = "__base__/sound/open-close/fluid-open.ogg", volume = 0.55},
    close_sound = {filename = "__base__/sound/open-close/fluid-close.ogg", volume = 0.54},
    working_sound =
    {
      sound = sound_variations("__base__/sound/chemical-plant", 3, 0.5),
      apparent_volume = 1.5,
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    crafting_speed = 1,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 4 }
    },
    energy_usage = "100kW",
    crafting_categories = {"pasting"},
    fluid_boxes =
    {
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections =
        {
          {
            flow_direction="output",
            direction = defines.direction.north,
            position = {0, -1}
          }
        }
      }
    }
  },
  {
	type = "recipe-category",
	name = "cumming"
  },
  {
    type = "assembling-machine",
    name = "goodra",
    icon = "__JMod2__/icons/media/pkmn/goodra.png",
	icon_size = 32,
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "goodra"},
    fast_replaceable_group = "goodra",
    max_health = 300,
    corpse = "chemical-plant-remnants",
    dying_explosion = "chemical-plant-explosion",
    icon_draw_specification = {shift = {0, -0.3}},
    collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
    selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.4,
    module_slots = 3,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},

    graphics_set =
    {
      animation =
      {
        layers =
        {
          {
            filename = "__JMod2__/entity/goodra/goodra.png",
            priority = "high",
            width = 1831,
            height = 1626,
            shift = util.by_pixel(6, 10),
            scale = 0.082
          }
        }
      }
    },
    impact_category = "metal-large",
    open_sound = {filename = "__base__/sound/open-close/fluid-open.ogg", volume = 0.55},
    close_sound = {filename = "__base__/sound/open-close/fluid-close.ogg", volume = 0.54},
    working_sound =
    {
      sound = sound_variations("__base__/sound/chemical-plant", 3, 0.5),
      apparent_volume = 1.5,
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    crafting_speed = 1,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 3 }
    },
    energy_usage = "100kW",
    crafting_categories = {"cumming"},
    fluid_boxes =
    {
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections =
        {
          {
            flow_direction="output",
            direction = defines.direction.east,
            position = {2, 1}
          }
        }
      }
    }
  },
  
  {
	type = "recipe-category",
	name = "crystalizing"
  },
  {
    type = "assembling-machine",
    name = "crystalizer",
    icon = "__JMod2__/icons/media/minecraft/crystalizer.png",
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "crystalizer"},
    fast_replaceable_group = "crystalizer",
    max_health = 300,
    corpse = "small-remnants",
    icon_draw_specification = {shift = {0, 0}},
    collision_box = {{-0.35, -0.35}, {0.35, 0.35}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.4,
    module_slots = 2,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},

    graphics_set =
    {
      animation =
      {
        layers =
        {
          {
            filename = "__JMod2__/entity/crystalizer/crystalizer.png",
            priority = "high",
            width = 64,
            height = 91,
            shift = util.by_pixel(0, -6.75),
            scale = 0.5
          }
        }
      },
	  working_visualisations =
      {
        {
		  animation =
		  {
		    filename = "__JMod2__/entity/crystalizer/crystalizer_active.png",
            priority = "high",
            width = 64,
            height = 91,
            shift = util.by_pixel(0, -6.75),
            scale = 0.5
		  }
		}
	  }
    },
    impact_category = "metal-large",
    open_sound = {filename = "__base__/sound/open-close/fluid-open.ogg", volume = 0.55},
    close_sound = {filename = "__base__/sound/open-close/fluid-close.ogg", volume = 0.54},
    working_sound =
    {
      sound = sound_variations("__JMod2__/sound/compressor", 1, 0.5),
      apparent_volume = 1.5,
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    crafting_speed = 0.75,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 5 }
    },
    energy_usage = "1500kW",
    crafting_categories = {"crystalizing"},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 5000,
        pipe_connections =
        {
          {
            flow_direction = "input",
            direction = defines.direction.south,
            position = {0, 0}
          }
        }
      }
    }
  },
  
  {
	type = "recipe-category",
	name = "pressing"
  },
  {
    type = "assembling-machine",
    name = "press",
    icon = "__JMod2__/icons/media/minecraft/press.png",
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "press"},
    fast_replaceable_group = "press",
    max_health = 300,
    corpse = "small-remnants",
    icon_draw_specification = {shift = {0, 0}},
    collision_box = {{-0.35, -0.35}, {0.35, 0.35}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 2,
    module_slots = 3,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"},
	allowed_module_categories = {"spin-speed", "quality"},

    graphics_set =
    {
      animation =
      {
        layers =
        {
          {
            filename = "__JMod2__/entity/press/press.png",
            priority = "extra-high",
            width = 64,
            height = 194,
			frame_count = 30,
            line_length = 10,
            shift = util.by_pixel(0, -32.5),
            scale = 0.5
          },
		  {
            filename = "__JMod2__/entity/press/press_shadow.png",
            priority = "extra-high",
            width = 377,
            height = 65,
			frame_count = 30,
            line_length = 3,
            shift = util.by_pixel(78.25, 0),
            scale = 0.5,
			draw_as_shadow = true
          }
        }
      },
    },
    impact_category = "metal-large",
    open_sound = {filename = "__base__/sound/open-close/metal-small-open.ogg", volume = 0.55},
    close_sound = {filename = "__base__/sound/open-close/metal-small-close.ogg", volume = 0.54},
    working_sound =
		{
			sound =
			{
				filename = "__JMod2__/sound/cogs.ogg",
				volume = 0.4
			},
			idle_sound =
			{
				filename = "__JMod2__/sound/cogs.ogg",
				volume = 0.4
			},
			sound_accents =
			{
				sound =
				{
					filename = "__JMod2__/sound/mc-bonk.ogg",
					volume = 0.75
				},
				frame = 15
			},
			max_sounds_per_type = 16
		},
    crafting_speed = 0.25,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 1.5 }
    },
    energy_usage = "32kW",
    crafting_categories = {"pressing"},
	rotate = false,
  },
  
	{
		type = "electric-energy-interface",
		name = "waterwheel",
		icon = "__JMod2__/icons/missing.png",
		icon_size = 64,
		flags = {"placeable-neutral", "player-creation", "not-rotatable"},
		collision_mask = {layers={object=true, train=true, is_object=true, is_lower_object=true}}, -- collide just with object-layer and train-layer which don't collide with water, this allows us to build on 1 tile wide ground
		tile_buildability_rules =
		{
			{area = {{-1.4, 0.4}, {1.4, 0.4}}, required_tiles = {layers={water_tile=true}}, colliding_tiles = {layers={}}},
		},
		minable = {mining_time = 0.1, result = "waterwheel"},
		fast_replaceable_group = "waterwheel",
		corpse = "medium-remnants",
		collision_box = {{-1.35, -0.35}, {1.35, 0.35}},
		selection_box = {{-1.5, -0.5}, {1.5, 0.5}},
		energy_source =
		{
			type = "electric",
			buffer_capacity = "64kJ",
			usage_priority = "primary-output",
			input_flow_limit = "0kW",
			output_flow_limit = "128kW",
			render_no_power_icon = false
		},
		continuous_animation = true,
		energy_production = "64kW",
		energy_usage = "0kW",
		animation = {
			filename = "__JMod2__/entity/waterwheel/waterwheel.png", --TODO: make custom graphic
			priority = "high",
			width = 192,
			height = 64,
			scale = 0.5
		},
		vehicle_impact_sound =  { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65},
		working_sound =
		{
			sound =
			{
				filename = "__JMod2__/sound/cogs.ogg",
				volume = 0.4
			},
			idle_sound =
			{
				filename = "__JMod2__/sound/cogs.ogg",
				volume = 0.4
			},
			max_sounds_per_type = 3
		},
	},
	{
    type = "assembling-machine",
    name = "oil-refinery-invert",
    icon = "__base__/graphics/icons/oil-refinery.png",
    flags = {"placeable-neutral","player-creation"},
    minable = {mining_time = 0.2, result = "oil-refinery-invert"},
    fast_replaceable_group = "oil-refinery",
    max_health = 350,
    corpse = "oil-refinery-remnants",
    dying_explosion = "oil-refinery-explosion",
    icon_draw_specification = {scale = 2, shift = {0, -0.3}},
    circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
    circuit_connector = circuit_connector_definitions["oil-refinery"],
    collision_box = {{-2.4, -2.4}, {2.4, 2.4}},
    collision_mask = {layers={item=true, object=true, player=true, water_tile=true, elevated_rail=true, is_object=true, is_lower_object=true, meltable=true}},
    selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.3,
    module_slots = 3,
    allowed_effects = {"consumption", "speed", "productivity", "pollution"},
    crafting_categories = {"oil-processing"},
    crafting_speed = 1,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 6 }
    },
    energy_usage = "420kW",

    graphics_set =
    {
      animation = make_4way_animation_from_spritesheet(
      {
        layers =
        {
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery.png",
            width = 386,
            height = 430,
            shift = util.by_pixel(0, -7.5),
            scale = 0.5
          },
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-shadow.png",
            width = 674,
            height = 426,
            shift = util.by_pixel(82.5, 26.5),
            draw_as_shadow = true,
            scale = 0.5
          }
        }
      }),

      working_visualisations =
      {
        {
          fadeout = true,
          constant_speed = true,
          north_position = util.by_pixel(34, -65),
          east_position = util.by_pixel(-52, -61),
          south_position = util.by_pixel(-59, -82),
          west_position = util.by_pixel(57, -58),
          animation =
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-fire.png",
            line_length = 10,
            width = 40,
            height = 81,
            frame_count = 60,
            animation_speed = 0.75,
            scale = 0.5,
            draw_as_glow = true,
            shift = util.by_pixel(0, -14.25)
          },
        },
        {
          fadeout = true,
          north_animation =
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-light.png",
            width = 321,
            height = 205,
            blend_mode = "additive",
            draw_as_glow = true,
            shift = util.by_pixel(-1, -50),
            scale = 0.5,
          },
          east_animation =
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-light.png",
            width = 321,
            x = 321;
            height = 205,
            blend_mode = "additive",
            draw_as_glow = true,
            shift = util.by_pixel(-1, -50),
            scale = 0.5,
          },
          south_animation =
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-light.png",
            width = 321,
            x = 321 * 2;
            height = 205,
            blend_mode = "additive",
            draw_as_glow = true,
            shift = util.by_pixel(-1, -50),
            scale = 0.5,
          },
          west_animation =
          {
            filename = "__base__/graphics/entity/oil-refinery/oil-refinery-light.png",
            width = 321,
            x = 321 * 3;
            height = 205,
            blend_mode = "additive",
            draw_as_glow = true,
            shift = util.by_pixel(-1, -50),
            scale = 0.5,
          },
        }
      }
    },
    impact_category = "metal-large",
    open_sound = sounds.metal_large_open,
    close_sound = sounds.metal_large_close,
    working_sound =
    {
      sound = { filename = "__base__/sound/oil-refinery.ogg" },
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    fluid_boxes =
    {
		{
			production_type = "output",
			pipe_covers = pipecoverspictures(),
			volume = 1000,
			pipe_connections =
			{
				{
					flow_direction="output",
					direction = defines.direction.south,
					position = {-1, 2}
				}
			}
		},
		{
			production_type = "output",
			pipe_covers = pipecoverspictures(),
			volume = 1000,
			pipe_connections =
			{
				{
					flow_direction="output",
					direction = defines.direction.south,
					position = {1, 2}
				}
			}
		},
		{
			production_type = "input",
			pipe_covers = pipecoverspictures(),
			volume = 100,
			pipe_connections =
			{
				{
					flow_direction = "input",
					direction = defines.direction.north,
					position = {-2, -2}
				}
			}
		},
		{
			production_type = "input",
			pipe_covers = pipecoverspictures(),
			volume = 100,
			pipe_connections =
			{
				{
					flow_direction = "input",
					direction = defines.direction.north,
					position = {0, -2}
				}
			}
		},
		{
			production_type = "input",
			pipe_covers = pipecoverspictures(),
			volume = 100,
			pipe_connections =
			{
				{
					flow_direction = "input",
					direction = defines.direction.north,
					position = {2, -2}
				}
			}
		}
	},
    water_reflection =
    {
      pictures =
      {
        filename = "__base__/graphics/entity/oil-refinery/oil-refinery-reflection.png",
        priority = "extra-high",
        width = 40,
        height = 48,
        shift = util.by_pixel(5, 95),
        variation_count = 4,
        scale = 5
      },
      rotate = false,
      orientation_to_variation = true
    }
  },
  {
    type = "plant",
    name = "cave-marrow-tree", -- food
    icon = "__JMod2__/icons/media/nms/marrow-bulb.png",
    flags = plant_flags,
    minable =
    {
      mining_particle = "wooden-particle",
      mining_time = 0.5,
      results = {{type = "item", name = "marrow-bulb", amount = 50}},
    },
    mining_sound = sound_variations("__space-age__/sound/mining/axe-mining-yumako-tree", 5, 0.6),
    mined_sound = sound_variations("__space-age__/sound/mining/mined-yumako-tree", 6, 0.3),
    growth_ticks = 7.5 * minutes,
    harvest_emissions = plant_harvest_emissions,
    emissions_per_second = plant_emissions,
    max_health = 50,
    collision_box = {{-0.8, -0.8}, {0.8, 0.8}},
    --collision_mask = {layers={player=true, ground_tile=true, train=true}},
    selection_box = {{-1, -1}, {1, 1}},
    drawing_box_vertical_extension = 0.8,
    subgroup = "trees",
    order = "a[tree]-c[gleba]-a[seedable]-a[cave-marrow-tree]",
    impact_category = "tree",
    --factoriopedia_simulation = simulations.factoriopedia_yumako_tree,
    autoplace =
    {
      control = "gleba_plants",
      order = "a[tree]-b[forest]-a",
      probability_expression = "0.2 * (max(tree_01, tree_02_red, tree_09_brown, tree_09_red)/4) * clamp(1 - tree_small_noise, 0, 2)",
      richness_expression = "random_penalty_at(3, 1)",
    },
    pictures =
    {
      --dead-grey-trunk
      {
        filename = "__JMod2__/entity/plant/cave-marrow/cave-marrow.png",
        width = 256,
        height = 256,
        shift = util.by_pixel(0, 0),
        scale = 0.5
      },
	},
    agricultural_tower_tint =
    {
      primary = {r = 0.552, g = 0.218, b = 0.218, a = 1.000}, -- #8c3737ff
      secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
    },
    map_color = {255, 255, 255},
  },
  
  {
		type = "electric-energy-interface",
		name = "power-waster",
		icon = "__JMod2__/icons/power-waster.png",
		icon_size = 64,
		flags = {"placeable-neutral", "player-creation", "not-rotatable"},
		minable = {mining_time = 0.1, result = "power-waster"},
		fast_replaceable_group = "power-waster",
		corpse = "medium-remnants",
		collision_box = {{-0.35, -0.35}, {0.35, 0.35}},
		selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
		energy_source =
		{
			type = "electric",
			buffer_capacity = "64kJ",
			usage_priority = "tertiary",
			input_flow_limit = "50kW",
			output_flow_limit = "0kW",
			render_no_power_icon = false
		},
		energy_production = "0kW",
		energy_usage = "50kW",
		picture =
		{
			layers =
			{
				  {
						filename = "__JMod2__/entity/power-waster/power-waster.png",
						priority = "high",
						width = 64,
						height = 66,
						shift = util.by_pixel(0, 1),
						scale = 0.5
				  },
				  {
						filename = "__JMod2__/entity/power-waster/power-waster-shadow.png",
						priority = "high",
						width = 79,
						height = 66,
						shift = util.by_pixel(7, 1),
						scale = 0.5,
						draw_as_shadow = true
				  }
			}
		},
		vehicle_impact_sound =  { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65},
	},
    {
		type = "recipe-category",
		name = "pkmn-badge"
	},
	{
		type = "assembling-machine",
		name = "pkmn-gym",
		icon = "__JMod2__/icons/media/pkmn/gym.png",
		icon_size = 96,
		flags = {"placeable-neutral", "player-creation", "placeable-player"},
		minable = {mining_time = 0.5, result = "pkmn-gym"},
		max_health = 1000,
		collision_box = {{-2.9, -1.9}, {2.9, 1.9}},
		selection_box = {{-3, -2}, {3, 2}},
		corpse = "big-remnants",
		dying_explosion = "medium-explosion",
        graphics_set =
        {  
		    animation = {
                layers = {
                    {
                        filename = "__JMod2__/entity/pkmn-gym/pkmn-gym.png",
                        priority = "high",
                        width = 384,
                        height = 256,
                        frame_count = 1,
                        line_length = 1,
                        shift = util.by_pixel(0, 0),
					    scale = 0.5
                    }
                }
            },
        },
		resistances =
		{
		  {
			type = "fire",
			decrease = 0,
			percent = 70
		  },
		  {
			type = "physical",
			decrease = 0,
			percent = 50
		  },
		  {
			type = "impact",
			decrease = 0,
			percent = 25
		  },
		  {
			type = "explosion",
			decrease = 0,
			percent = 25
		  },
		},
		open_sound = {
			filename = "__base__/sound/machine-open.ogg",
			volume = 0.85
		},
		close_sound = {
			filename = "__base__/sound/machine-close.ogg",
			volume = 0.75
		},
		vehicle_impact_sound = {
			filename = "__base__/sound/car-metal-impact.ogg",
			volume = 0.65
		},
		working_sound = {
			sound = {
				{
					filename = "__JMod2__/sound/gym.ogg",
					volume = 0.3
				}, {
					filename = "__JMod2__/sound/gym.ogg",
					volume = 0.3
				}
			},
			apparent_volume = 1.5
		},
		crafting_categories = {"pkmn-badge"},
		crafting_speed = 1,
		energy_source = {
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = {pollution = 4}
		},
		energy_usage = "75kW",
		ingredient_count = 2,
	},
})

local mam = table.deepcopy(data.raw.lab["lab"])
mam.name = "mam"
mam.minable.result = "mam"
mam.inputs = {
    "gift",
    "tree-branch",
    "candy-cane",
    "bow",
    "red-ornament",
    "blue-ornament",
    "copper-ornament",
    "iron-ornament",
    "ornament-bundle",
    "actual-snow",
    "wreath",
    "decoration",
    "wonder-star"
}

data.extend({mam})

