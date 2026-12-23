# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:tmp st set from entity @s EnderItems[{Slot:$(nbt)b}]
$data modify storage sacks:tmp slot set value "$(slot)"
function sacks:bank/stack
function sacks:bank/slot_apply with storage sacks:tmp
