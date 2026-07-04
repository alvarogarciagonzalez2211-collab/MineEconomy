kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_leggings"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_leggings",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:protection":5,"minecraft:unbreaking":5}},"minecraft:unbreakable":{},"minecraft:custom_model_data":9,"minecraft:attribute_modifiers":{modifiers:[{type:"minecraft:max_health",id:"armor_health",amount:2.0,operation:"add_value",slot:"legs"}]},"minecraft:custom_name":'{"text":"Pantalones del Guardián","color":"gold","bold":true}'}}}}
