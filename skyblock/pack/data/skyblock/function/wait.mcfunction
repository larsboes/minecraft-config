execute in minecraft:overworld run forceload add 0 0
execute in minecraft:overworld if loaded 0 64 0 run function skyblock:island
execute unless score #island skyblock matches 1 run schedule function skyblock:wait 5t replace
