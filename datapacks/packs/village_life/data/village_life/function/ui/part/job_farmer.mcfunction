data modify storage village_life:view jobs append value {"object":"atlas","sprite":"item/wheat"}
$data modify storage village_life:view jobs append value {"text":" $(n) ","color":"yellow","hover_event":{"action":"show_text","value":[{"text":"Farmer","color":"gold"},{"text":"\nfarms: wheat, carrot, potato, beetroot","color":"gray"}]}}
data modify storage village_life:view jobs append value {"text":"Farmer   ","color":"gray"}
