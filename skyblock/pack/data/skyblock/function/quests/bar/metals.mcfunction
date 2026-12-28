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
execute unless entity @s[advancements={skyblock:had/minecraft/netherite_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Netherite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_steel=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Steel","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_uranium=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Uranium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_lead=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Lead","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_tin=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Tin","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_osmium=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Osmium","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/gold_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Gold","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/copper_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Copper","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/iron_block=true}] run bossbar set skyblock:goal name ["",{"text":"Heavy metal: ","color":"yellow"},{"text":"Craft Block of Iron","color":"white"}]
