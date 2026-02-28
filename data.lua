require("prototypes.items")
require("prototypes.fluids")
require("prototypes.recipes")
require("prototypes.entities")
require("prototypes.item-groups")
require("prototypes.technology")
require("prototypes.module-category")
require("prototypes.resources")

if mods["hot-metals"] then
	table.insert(HotMetals.items, {name="thing",iconFolder="__JMod2__/icons/hot/"})
	table.insert(HotMetals.items, {name="iron-screw",iconFolder="__JMod2__/icons/hot/"})
	table.insert(HotMetals.items, {name="plasteel-plate",iconFolder="__JMod2__/icons/hot/"})
end

if mods["10-quadrillion-chicken-nuggets"] then
	table.insert(data.raw["technology"]["blood-vitrification"].prerequisites, "corpse-processing")
end