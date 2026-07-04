kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_sword"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":7,"minecraft:unbreaking":5,"minecraft:sweeping_edge":4,"minecraft:fire_aspect":3}},"minecraft:unbreakable":{},"minecraft:custom_model_data":1,"minecraft:custom_name":'{"text":"Espada de los Caídos","color":"red","bold":true}'}}}
