bossbar set skyblock:goal max 1
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/totem_of_undying=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/totem_of_undying=true}] run bossbar set skyblock:goal name ["",{"text":"Second chance: ","color":"yellow"},{"text":"Fabricate a Totem of Undying","color":"white"}]
