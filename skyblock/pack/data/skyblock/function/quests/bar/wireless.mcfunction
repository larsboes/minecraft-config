bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/spyglass=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/toms_storage/ts.wireless_terminal=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/toms_storage/ts.wireless_terminal=true}] run bossbar set skyblock:goal name ["",{"text":"Storage from afar: ","color":"yellow"},{"text":"Craft Wireless Terminal","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/spyglass=true}] run bossbar set skyblock:goal name ["",{"text":"Storage from afar: ","color":"yellow"},{"text":"Craft Spyglass","color":"white"}]
