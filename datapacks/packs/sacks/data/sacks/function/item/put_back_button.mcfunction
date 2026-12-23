# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:view d.actions append value {"label":{"text":"Put back $(carry)","color":"aqua"},"width":96,"action":{"type":"minecraft:run_command","command":"/trigger sack.withdraw set $(pb)"},"tooltip":{"text":"Puts what you carry back in the sack.","color":"gray"}}
