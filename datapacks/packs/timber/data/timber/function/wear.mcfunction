scoreboard players add @s timber.trees 1
execute if items entity @s weapon.mainhand minecraft:wooden_axe store result storage timber:wear damage double -0.01694915 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:stone_axe store result storage timber:wear damage double -0.00763359 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:copper_axe store result storage timber:wear damage double -0.00526316 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:iron_axe store result storage timber:wear damage double -0.00400000 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:golden_axe store result storage timber:wear damage double -0.03125000 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:diamond_axe store result storage timber:wear damage double -0.00064061 run scoreboard players get #felled timber
execute if items entity @s weapon.mainhand minecraft:netherite_axe store result storage timber:wear damage double -0.00049237 run scoreboard players get #felled timber
function timber:apply_wear with storage timber:wear
scoreboard players set @s sack.ab_hold 40
execute if score #planted timber matches 0 run title @s actionbar ["",{"text":"Timber! ","color":"green"},{"score":{"name":"#felled","objective":"timber"},"color":"yellow"},{"text":" logs","color":"green"}]
execute if score #planted timber matches 1 run title @s actionbar ["",{"text":"Timber! ","color":"green"},{"score":{"name":"#felled","objective":"timber"},"color":"yellow"},{"text":" logs, sapling planted","color":"green"}]
execute if score #felled timber = #allowed timber if score #allowed timber matches ..159 run tellraw @s {"text":"Timber stopped one use before your axe breaks. Repair it to fell the rest.","color":"gold"}
playsound minecraft:block.wood.break block @s ~ ~ ~ 1 0.8
