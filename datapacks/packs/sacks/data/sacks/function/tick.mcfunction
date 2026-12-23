# generated from sacks.manifest.ts - do not edit
scoreboard players remove @a[scores={sack.hold=1..}] sack.hold 1
scoreboard players remove @a[scores={sack.ab_hold=1..}] sack.ab_hold 1
execute as @a[scores={sack.menu=1..}] run function sacks:trigger/menu
execute as @a[scores={sack.withdraw=1..}] run function sacks:trigger/withdraw
execute as @a[scores={sack.buy=1..}] run function sacks:trigger/buy
tag @a[tag=sacks.quiet] remove sacks.quiet
