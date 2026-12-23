execute store result score @s utility.back_x run data get entity @s Pos[0] 1000
execute store result score @s utility.back_y run data get entity @s Pos[1] 1000
execute store result score @s utility.back_z run data get entity @s Pos[2] 1000
execute if dimension minecraft:overworld run scoreboard players set @s utility.back_dim 0
execute if dimension minecraft:the_nether run scoreboard players set @s utility.back_dim 1
execute if dimension minecraft:the_end run scoreboard players set @s utility.back_dim 2
scoreboard players set @s utility.back_set 1
