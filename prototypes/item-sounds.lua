local function item_sound(filename, volume)
	return
	{
		filename = "__JMod2__/sound/item/"..filename,
		volume = volume,
		aggregation = {max_count = 1, remove = true},
	}
end

local item_sounds =
{
	mc_sand_inventory_move = item_sound("mc-sand-inventory-move.ogg", 0.8),
	mc_sand_inventory_pickup = item_sound("mc-sand-inventory-pickup.ogg", 0.8),
	mc_gravel_inventory_move = item_sound("mc-gravel-inventory-move.ogg", 0.8),
	mc_gravel_inventory_pickup = item_sound("mc-gravel-inventory-pickup.ogg", 0.8),
}

return item_sounds