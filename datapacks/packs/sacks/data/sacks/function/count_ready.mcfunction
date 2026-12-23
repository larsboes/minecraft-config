# generated from sacks.manifest.ts - do not edit
scoreboard players set #ready sacks.calc 0
execute store result score #ok sacks.calc run function sacks:check/capacity
scoreboard players operation #ready sacks.calc += #ok sacks.calc
scoreboard players set #ok sacks.calc 0
execute unless score @s sack.u_magnet matches 1 store result score #ok sacks.calc run function sacks:check/magnet
scoreboard players operation #ready sacks.calc += #ok sacks.calc
scoreboard players set #ok sacks.calc 0
execute unless score @s sack.u_smelter matches 1 store result score #ok sacks.calc run function sacks:check/smelter
scoreboard players operation #ready sacks.calc += #ok sacks.calc
scoreboard players set #ok sacks.calc 0
execute unless score @s sack.u_mobs matches 1 store result score #ok sacks.calc run function sacks:check/mobs
scoreboard players operation #ready sacks.calc += #ok sacks.calc
scoreboard players set #ok sacks.calc 0
execute unless score @s sack.u_nether matches 1 store result score #ok sacks.calc run function sacks:check/nether
scoreboard players operation #ready sacks.calc += #ok sacks.calc
