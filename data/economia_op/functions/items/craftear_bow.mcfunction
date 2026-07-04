kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:bow"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:power":7,"minecraft:punch":3,"minecraft:unbreaking":5,"minecraft:flame":1,"minecraft:infinity":1}},"minecraft:unbreakable":{},"minecraft:custom_model_data":6,"minecraft:custom_name":'{"text":"Arco de la Tempestad","color":"yellow","bold":true}'}}}
