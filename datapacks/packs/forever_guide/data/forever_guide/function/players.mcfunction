schedule function forever_guide:players 20t replace
scoreboard players enable @a quests
execute as @a unless score @s quests.migrated matches 1 run function forever_guide:migrate
execute as @a[advancements={forever_guide:timber=false},scores={timber.trees=1..}] run advancement grant @s only forever_guide:timber
execute as @a[advancements={forever_guide:replant=false},scores={replant.crops=1..}] run advancement grant @s only forever_guide:replant
execute as @a[advancements={forever_guide:seasons=false},scores={quests.slept=1..}] run advancement grant @s only forever_guide:seasons
execute as @a[advancements={forever_guide:village_life=false},gamemode=!spectator] at @s if entity @e[type=minecraft:marker,tag=vl.village,scores={vl.level=1..},distance=..48] run advancement grant @s only forever_guide:village_life
execute as @a[advancements={forever_guide:granary=false},scores={vl.built=1..}] run advancement grant @s only forever_guide:granary
execute as @a[advancements={forever_guide:farm_free_greens=false},gamemode=!spectator] at @s if entity @e[type=minecraft:marker,tag=vl.village,scores={vl.level=2..},distance=..48] run advancement grant @s only forever_guide:farm_free_greens
execute as @a[advancements={forever_guide:foundry_metals=false},gamemode=!spectator] at @s if entity @e[type=minecraft:marker,tag=vl.village,scores={vl.level=3..},distance=..48] run advancement grant @s only forever_guide:foundry_metals
execute as @a[advancements={forever_guide:waystones=false},scores={waystones.trips=1..}] run advancement grant @s only forever_guide:waystones
