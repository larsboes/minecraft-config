bossbar set skyblock:goal max 4
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/sky_trees/iron_hammer=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/hopper=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/piston=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/sky_trees/auto_hammer=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/sky_trees/auto_hammer=true}] run bossbar set skyblock:goal name ["",{"text":"Hands off: ","color":"yellow"},{"text":"Craft Auto Hammer","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/piston=true}] run bossbar set skyblock:goal name ["",{"text":"Hands off: ","color":"yellow"},{"text":"Craft Piston","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/hopper=true}] run bossbar set skyblock:goal name ["",{"text":"Hands off: ","color":"yellow"},{"text":"Craft Hopper","color":"white"}]
execute unless entity @s[advancements={skyblock:had/sky_trees/iron_hammer=true}] run bossbar set skyblock:goal name ["",{"text":"Hands off: ","color":"yellow"},{"text":"Craft Iron Hammer","color":"white"}]
