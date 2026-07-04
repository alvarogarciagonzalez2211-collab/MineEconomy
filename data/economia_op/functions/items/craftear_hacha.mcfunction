kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_axe"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_axe",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:efficiency":7,"minecraft:sharpness":7,"minecraft:unbreaking":5,"minecraft:mending":1}},"minecraft:unbreakable":{},"minecraft:custom_model_data":3,"minecraft:custom_name":'{"text":"Hacha del Éxodo","color":"dark_red","bold":true}'}}}
