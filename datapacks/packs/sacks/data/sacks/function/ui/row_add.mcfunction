# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"$(sprite)"},{"text":" $(label) ","color":"white"},{"text":"$(cnt)","color":"$(col)"}],"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.withdraw set $(w)"},"tooltip":{"text":"$(tip)","color":"gray"}}
