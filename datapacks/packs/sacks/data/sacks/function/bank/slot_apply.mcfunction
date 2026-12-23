# generated from sacks.manifest.ts - do not edit
$execute if score #take sacks.calc matches 1.. if score #left sacks.calc matches 0 run item replace entity @s $(slot) with minecraft:air
$execute if score #take sacks.calc matches 1.. if score #left sacks.calc matches 1.. run item modify entity @s $(slot) {type:"minecraft:set_count",count:{type:"minecraft:score",target:{type:"minecraft:fixed",name:"#left"},score:"sacks.calc"}}
