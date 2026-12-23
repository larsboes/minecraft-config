# generated from sacks.manifest.ts - do not edit
$execute unless data entity @s Inventory[{Slot:$(nbt)b}] run return 0
$data modify storage sacks:tmp st set from entity @s Inventory[{Slot:$(nbt)b}]
function sacks:bank/stack
function sacks:bank/slot_apply with storage sacks:tmp
