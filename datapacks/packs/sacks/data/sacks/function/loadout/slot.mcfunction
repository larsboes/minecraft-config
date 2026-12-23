# generated from sacks.manifest.ts - do not edit
$execute if items entity @s hotbar.$(n) #sacks:bundles[minecraft:custom_data~{sack:"universal"}] run return run function sacks:loadout/drop with storage sacks:tmp lo.s$(n)
$execute if data entity @s Inventory[{Slot:$(n)b}] run data modify storage sacks:tmp cur append from entity @s Inventory[{Slot:$(n)b}]
$item replace entity @s hotbar.$(n) with minecraft:air
$execute unless data storage sacks:loadouts p$(pid).s$(t)[{Slot:$(n)b}] run return 0
$data modify storage sacks:tmp one set from storage sacks:loadouts p$(pid).s$(t)[{Slot:$(n)b}]
data remove storage sacks:tmp one.Slot
data modify entity @e[type=minecraft:armor_stand,tag=sacks.loadout,limit=1] equipment.mainhand set from storage sacks:tmp one
$item replace entity @s hotbar.$(n) from entity @e[type=minecraft:armor_stand,tag=sacks.loadout,limit=1] weapon.mainhand
