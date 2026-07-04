# Spawn enemigo débil (Zombi con armadura)
# Usa: /function economia_op:enemigos/spawn_debil

summon zombie ~ ~ ~ {CustomName:'{"text":"Guardia de Hierro","color":"red"}',DeathLootTable:"economia_op:entities/guardia_debil",Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.attackDamage",Base:8.0d}],ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:iron_leggings",Count:1b},{id:"minecraft:iron_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],HandItems:[{id:"minecraft:iron_sword",Count:1b},{}],ArmorDropChance:0.75,HandDropChance:0.5}