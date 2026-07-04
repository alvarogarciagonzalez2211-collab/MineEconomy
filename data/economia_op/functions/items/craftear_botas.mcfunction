kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_boots"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_boots",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:protection":5,"minecraft:unbreaking":5,"minecraft:feather_falling":5}},"minecraft:unbreakable":{},"minecraft:custom_model_data":10,"minecraft:attribute_modifiers":{modifiers:[{type:"minecraft:max_health",id:"armor_health",amount:2.0,operation:"add_value",slot:"feet"}]},"minecraft:custom_name":'{"text":"Botas del Guardián","color":"gold","bold":true}'}}}}
