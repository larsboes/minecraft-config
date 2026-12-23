# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:view d.actions append value {"label":{"text":"Upgrade to tier $(next)","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.buy set 1"},"tooltip":{"text":"Takes the costs above: the sack first, then your inventory.","color":"gray"}}
