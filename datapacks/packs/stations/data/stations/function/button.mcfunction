$data modify storage stations:book stops append value {id:$(id),button:{width:150,tooltip:"Make a ticket for 1 paper",action:{type:"minecraft:run_command",command:"/trigger tickets set $(id)"}}}
data modify storage stations:book stops[-1].button.label set from entity @s data.name
