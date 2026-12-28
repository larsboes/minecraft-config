bossbar set skyblock:goal max 10
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/constructionstick/netherite_stick=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/constructionstick/template_angel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/elevatorid/elevator_white=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/mega_torch=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/lodestone=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/crafter=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/diamond_hammer=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/jungle_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/mushroom_island=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/builder_seal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/builder_seal=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Craft Seal of the Builder","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/mushroom_island=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Mushroom Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/jungle_island=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Jungle Island","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/diamond_hammer=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Diamond Hammer","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/crafter=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Crafter","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/lodestone=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Lodestone","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/mega_torch=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Mega Torch","color":"white"}]
execute unless entity @s[advancements={skyblock:had/elevatorid/elevator_white=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 White Elevator","color":"white"}]
execute unless entity @s[advancements={skyblock:had/constructionstick/template_angel=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Angel Stick Template","color":"white"}]
execute unless entity @s[advancements={skyblock:had/constructionstick/netherite_stick=true}] run bossbar set skyblock:goal name ["",{"text":"Seal of the Builder: ","color":"yellow"},{"text":"Get 1 Netherite Stick","color":"white"}]
