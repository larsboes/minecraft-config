execute if block ~ ~1 ~ #timber:natural_logs positioned ~ ~1 ~ run return run function timber:climb
execute if block ~ ~1 ~ #minecraft:leaves[persistent=false] run scoreboard players set #tree timber 1
execute if block ~ ~1 ~ #timber:canopy run scoreboard players set #tree timber 1
execute if block ~1 ~ ~ #minecraft:leaves[persistent=false] run scoreboard players set #tree timber 1
execute if block ~1 ~ ~ #timber:canopy run scoreboard players set #tree timber 1
execute if block ~-1 ~ ~ #minecraft:leaves[persistent=false] run scoreboard players set #tree timber 1
execute if block ~-1 ~ ~ #timber:canopy run scoreboard players set #tree timber 1
execute if block ~ ~ ~1 #minecraft:leaves[persistent=false] run scoreboard players set #tree timber 1
execute if block ~ ~ ~1 #timber:canopy run scoreboard players set #tree timber 1
execute if block ~ ~ ~-1 #minecraft:leaves[persistent=false] run scoreboard players set #tree timber 1
execute if block ~ ~ ~-1 #timber:canopy run scoreboard players set #tree timber 1
