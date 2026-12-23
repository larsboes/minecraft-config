execute if score @s vl.kind matches 1 run function village_life:proposal/ghost_post
execute if score @s vl.kind matches 2 run summon minecraft:block_display ~ ~ ~ {Tags:["vl.ghost"],Glowing:1b,glow_color_override:16766287,block_state:{id:"minecraft:bell",properties:{attachment:"floor"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.05f,-0.05f,-0.05f],scale:[1.1f,1.1f,1.1f]}}
execute if score @s vl.kind matches 1 run summon minecraft:text_display ~0.5 ~5.4 ~0.5 {Tags:["vl.ghost"],billboard:"center",see_through:1b,text:[{"text":"Village bell?","color":"gold","bold":true},{"text":"\nanswer in the dialog","color":"gray"}]}
execute if score @s vl.kind matches 2 run summon minecraft:text_display ~0.5 ~1.6 ~0.5 {Tags:["vl.ghost"],billboard:"center",see_through:1b,text:[{"text":"Village bell?","color":"gold","bold":true}]}
playsound minecraft:block.amethyst_block.chime master @a ~ ~ ~ 1 1.2
