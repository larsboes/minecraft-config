bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/enchanting_table=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/bookshelf=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/enchanted_item=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/enchanted_item=true}] run bossbar set skyblock:goal name ["",{"text":"A little magic: ","color":"yellow"},{"text":"Enchant an item","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/bookshelf=true}] run bossbar set skyblock:goal name ["",{"text":"A little magic: ","color":"yellow"},{"text":"Craft 15 Bookshelf","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/enchanting_table=true}] run bossbar set skyblock:goal name ["",{"text":"A little magic: ","color":"yellow"},{"text":"Craft Enchanting Table","color":"white"}]
