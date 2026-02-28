local frep = require("__fdsl__.lib.recipe")
local ftech = require("__fdsl__.lib.technology")

frep.replace_ingredient("rail", "lumber", "treated-lumber")
data.raw.recipe["bioluminescent-lumber-mill"]=nil
data.raw.recipe["lumber-mill-augmenting"]=nil
ftech.remove_unlock("bioinfusor", "bioluminescent-lumber-mill")