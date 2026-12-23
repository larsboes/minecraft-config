# generated from sacks.manifest.ts - do not edit
$execute unless data storage sacks:idx m.$(key) run return 0
$data modify storage sacks:tmp i set from storage sacks:idx m.$(key)
return 1
