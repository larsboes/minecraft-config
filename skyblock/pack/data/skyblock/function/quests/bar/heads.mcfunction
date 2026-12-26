bossbar set skyblock:goal max 2
scoreboard players set #have sq.calc 0
execute if entity @s[advancements={skyblock:had/minecraft/creeper_head=true}] run scoreboard players add #have sq.calc 1
execute if entity @s[advancements={skyblock:had/minecraft/skeleton_skull=true}] run scoreboard players add #have sq.calc 1
execute store result bossbar skyblock:goal value run scoreboard players get #have sq.calc
execute unless entity @s[advancements={skyblock:had/minecraft/skeleton_skull=true}] run bossbar set skyblock:goal name ["",{"text":"Head hunter: ","color":"yellow"},{"text":"Fabricate a Skeleton Skull","color":"white"}]
execute unless entity @s[advancements={skyblock:had/minecraft/creeper_head=true}] run bossbar set skyblock:goal name ["",{"text":"Head hunter: ","color":"yellow"},{"text":"Fabricate a Creeper Head","color":"white"}]
