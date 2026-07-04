kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_shovel"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_shovel",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:efficiency":7,"minecraft:silk_touch":1,"minecraft:unbreaking":5,"minecraft:mending":1}},"minecraft:unbreakable":{},"minecraft:custom_model_data":5,"minecraft:custom_name":'{"text":"Pala de los Cimientos","color":"aqua","bold":true}'}}}
