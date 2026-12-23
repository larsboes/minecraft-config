# generated from sacks.manifest.ts - do not edit
execute if score @s sack.menu matches 1 if entity @s[tag=!sacks.quiet] run return run function sacks:open_menu
execute if score @s sack.menu matches 2 run return run function sacks:view/upgrades
execute if score @s sack.menu matches 3 run return run function sacks:deposit
execute if score @s sack.menu matches 10 run return run function sacks:view/page/mining
execute if score @s sack.menu matches 11 run return run function sacks:view/page/ores
execute if score @s sack.menu matches 12 run return run function sacks:view/page/smelted
execute if score @s sack.menu matches 13 run return run function sacks:view/page/earth
execute if score @s sack.menu matches 14 run return run function sacks:view/page/forest
execute if score @s sack.menu matches 15 run return run function sacks:view/page/harvest
execute if score @s sack.menu matches 16 run return run function sacks:view/page/mobs
execute if score @s sack.menu matches 17 run return run function sacks:view/page/nether
execute if score @s sack.menu matches 4 run return run function sacks:view/vault
execute if score @s sack.menu matches 5 run return run function sacks:import/run
execute if score @s sack.menu matches 9 run return run function sacks:near/run
execute if score @s sack.menu matches 6 run return run function sacks:view/loadouts
execute if score @s sack.menu matches 7 run return run function sacks:view/gear
execute if score @s sack.menu matches 8 run return run function sacks:view/find
execute if score @s sack.menu matches 101 run return run function sacks:view/find/a
execute if score @s sack.menu matches 102 run return run function sacks:view/find/b
execute if score @s sack.menu matches 103 run return run function sacks:view/find/c
execute if score @s sack.menu matches 104 run return run function sacks:view/find/d
execute if score @s sack.menu matches 105 run return run function sacks:view/find/e
execute if score @s sack.menu matches 106 run return run function sacks:view/find/f
execute if score @s sack.menu matches 107 run return run function sacks:view/find/g
execute if score @s sack.menu matches 108 run return run function sacks:view/find/h
execute if score @s sack.menu matches 109 run return run function sacks:view/find/i
execute if score @s sack.menu matches 110 run return run function sacks:view/find/j
execute if score @s sack.menu matches 111 run return run function sacks:view/find/k
execute if score @s sack.menu matches 112 run return run function sacks:view/find/l
execute if score @s sack.menu matches 113 run return run function sacks:view/find/m
execute if score @s sack.menu matches 114 run return run function sacks:view/find/n
execute if score @s sack.menu matches 115 run return run function sacks:view/find/o
execute if score @s sack.menu matches 116 run return run function sacks:view/find/p
execute if score @s sack.menu matches 117 run return run function sacks:view/find/q
execute if score @s sack.menu matches 118 run return run function sacks:view/find/r
execute if score @s sack.menu matches 119 run return run function sacks:view/find/s
execute if score @s sack.menu matches 120 run return run function sacks:view/find/t
execute if score @s sack.menu matches 121 run return run function sacks:view/find/u
execute if score @s sack.menu matches 122 run return run function sacks:view/find/v
execute if score @s sack.menu matches 123 run return run function sacks:view/find/w
execute if score @s sack.menu matches 124 run return run function sacks:view/find/x
execute if score @s sack.menu matches 125 run return run function sacks:view/find/y
execute if score @s sack.menu matches 126 run return run function sacks:view/find/z
execute if score @s sack.menu matches 1001.. run scoreboard players operation #gidx sacks.calc = @s sack.menu
execute if score @s sack.menu matches 1001.. run scoreboard players remove #gidx sacks.calc 1001
execute if score @s sack.menu matches 1001.. run return run function sacks:gear/take
execute if score @s sack.menu matches 71..74 run scoreboard players operation #target sacks.calc = @s sack.menu
execute if score @s sack.menu matches 71..74 run scoreboard players remove #target sacks.calc 70
execute if score @s sack.menu matches 71..74 run return run function sacks:loadout/switch
execute if score @s sack.menu matches 60 run return run function sacks:view/vault_group/v_colour
execute if score @s sack.menu matches 61 run return run function sacks:view/vault_group/v_wood
execute if score @s sack.menu matches 62 run return run function sacks:view/vault_group/v_bricks
execute if score @s sack.menu matches 63 run return run function sacks:view/vault_group/v_stone
execute if score @s sack.menu matches 64 run return run function sacks:view/vault_group/v_glass
execute if score @s sack.menu matches 65 run return run function sacks:view/vault_group/v_nature
execute if score @s sack.menu matches 66 run return run function sacks:view/vault_group/v_redstone
execute if score @s sack.menu matches 67 run return run function sacks:view/vault_group/v_utility
execute if score @s sack.menu matches 68 run return run function sacks:view/vault_group/v_gear
execute if score @s sack.menu matches 69 run return run function sacks:view/vault_group/v_food
execute if score @s sack.menu matches 70 run return run function sacks:view/vault_group/v_misc
execute if score @s sack.menu matches 30 run return run function sacks:view/up/capacity
execute if score @s sack.menu matches 31 run return run function sacks:view/up/magnet
execute if score @s sack.menu matches 32 run return run function sacks:view/up/smelter
execute if score @s sack.menu matches 33 run return run function sacks:view/up/mobs
execute if score @s sack.menu matches 34 run return run function sacks:view/up/nether
