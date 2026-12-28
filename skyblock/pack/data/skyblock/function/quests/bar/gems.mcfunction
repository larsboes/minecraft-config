bossbar set skyblock:goal max 8
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/diamond_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/emerald_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/quartz_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/mekanism/block_fluorite=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/quartz_block=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/ae2/fluix_block=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/ae2/fluix_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Fluix Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/ae2/quartz_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Certus Quartz Block","color":"white"}]
execute unless entity @s[advancements={skyblock:had/mekanism/block_fluorite=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Fluorite","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/amethyst_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Amethyst","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/quartz_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Quartz","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/lapis_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Lapis Lazuli","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/emerald_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Emerald","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/diamond_block=true}] run bossbar set skyblock:goal name ["",{"text":"Shiny: ","color":"yellow"},{"text":"Craft Block of Diamond","color":"white"}]
