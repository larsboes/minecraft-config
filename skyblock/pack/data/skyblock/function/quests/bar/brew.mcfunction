bossbar set skyblock:goal max 3
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/brewing_stand=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/nether_wart=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/brewed_potion=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/brewed_potion=true}] run bossbar set skyblock:goal name ["",{"text":"Bubbling: ","color":"yellow"},{"text":"Brew a potion","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/nether_wart=true}] run bossbar set skyblock:goal name ["",{"text":"Bubbling: ","color":"yellow"},{"text":"Get Nether Wart","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/brewing_stand=true}] run bossbar set skyblock:goal name ["",{"text":"Bubbling: ","color":"yellow"},{"text":"Craft Brewing Stand","color":"white"}]
