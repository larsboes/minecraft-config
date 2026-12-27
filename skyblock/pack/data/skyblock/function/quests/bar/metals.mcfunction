bossbar set skyblock:goal max 9
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/iron_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/gold_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_osmium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_tin=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_lead=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_uranium=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_steel=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/netherite_block=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Netherite Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Steel Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_uranium=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Uranium Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_lead=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Lead Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_tin=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Tin Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_osmium=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Osmium Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/gold_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Gold Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Copper Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Iron Block","color":"white"}]
