# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:view d.actions append value {"label":[{"text":"$(mark)","color":"$(col)"},{"text":"Set $(k)  ","color":"$(col)"},$(icons)],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set $(code)"},"tooltip":{"text":"$(tip)","color":"gray"}}
