bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/redstone_torch=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedstorage/chest=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sophisticatedstorage/basic_to_copper_tier_upgrade=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sophisticatedstorage/basic_to_copper_tier_upgrade=true}] run bossbar set skyblock:goal name ["",{"text":"Bigger chests: ","color":"yellow"},{"text":"Craft Basic to Copper Tier Upgrade","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sophisticatedstorage/chest=true}] run bossbar set skyblock:goal name ["",{"text":"Bigger chests: ","color":"yellow"},{"text":"Craft a Sophisticated Chest","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/redstone_torch=true}] run bossbar set skyblock:goal name ["",{"text":"Bigger chests: ","color":"yellow"},{"text":"Craft Redstone Torch","color":"white"}]
