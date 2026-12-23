# generated from sacks.manifest.ts - do not edit
execute unless data storage sacks:tmp list[0] run return 0
data modify storage sacks:tmp st set from storage sacks:tmp list[0]
data remove storage sacks:tmp list[0]
function sacks:near/entry
function sacks:near/entries
