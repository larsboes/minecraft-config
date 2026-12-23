execute if score #budget timber matches ..0 run return 0
setblock ~ ~ ~ minecraft:air destroy
scoreboard players remove #budget timber 1
scoreboard players add #felled timber 1
function timber:spread
