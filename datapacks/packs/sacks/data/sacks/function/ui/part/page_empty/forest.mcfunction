# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:view d.actions append value {"label":{"text":"+ $(e) more it collects","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 14"},"tooltip":[{"text":"Not collected yet:","color":"white"},$(empty)]}
