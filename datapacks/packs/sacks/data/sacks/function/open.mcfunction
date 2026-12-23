# generated from sacks.manifest.ts - do not edit
advancement revoke @s only sacks:use_sack
execute if score @s sack.hold matches 1.. run return run scoreboard players set @s sack.hold 4
scoreboard players set @s sack.hold 4
execute if items entity @s weapon.mainhand #sacks:bundles[minecraft:custom_data~{sack:"universal"}] run return run function sacks:open_menu
execute if items entity @s weapon.offhand #sacks:bundles[minecraft:custom_data~{sack:"universal"}] run return run function sacks:open_menu
