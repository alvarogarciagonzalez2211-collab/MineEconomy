# Construcción del Trial Chamber
# Dimensiones: 15x10x15 (ancho x alto x largo)

fill ~-7 ~-1 ~-7 ~7 ~8 ~7 stone_bricks
fill ~-6 ~ ~-6 ~6 ~7 ~6 air
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone replace stone_bricks

# Entrada
setblock ~ ~ ~-7 air
setblock ~ ~1 ~-7 air

# Salida con cofre de recompensa
setblock ~ ~ ~7 air
setblock ~ ~ ~7 chest[facing=south]{CustomName:'{"text":"Recompensa","color":"gold"}'}

# Iluminación
fill ~-6 ~1 ~-6 ~6 ~7 ~6 redstone_torch[attachment=floor] replace air

# Spawners para enemigos débiles (zombies/esqueletos con armadura)
setblock ~-3 ~1 ~-2 spawner{SpawnData:{id:"minecraft:zombie",CustomName:'{"text":"Guardia de Hierro","color":"red"}',Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.attackDamage",Base:8.0d}],ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:iron_leggings",Count:1b},{id:"minecraft:iron_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],HandItems:[{id:"minecraft:iron_sword",Count:1b},{}],DeathLootTable:"economia_op:entities/guardia_debil"},Delay:20}
setblock ~3 ~1 ~-2 spawner{SpawnData:{id:"minecraft:skeleton",CustomName:'{"text":"Arquero de Hierro","color":"brown"}',Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.attackDamage",Base:8.0d}],ArmorItems:[{id:"minecraft:chainmail_boots",Count:1b},{id:"minecraft:chainmail_leggings",Count:1b},{id:"minecraft:chainmail_chestplate",Count:1b},{id:"minecraft:chainmail_helmet",Count:1b}],HandItems:[{id:"minecraft:bow",Count:1b},{}],DeathLootTable:"economia_op:entities/guardia_debil"},Delay:20}
setblock ~-3 ~1 ~2 spawner{SpawnData:{id:"minecraft:zombie",CustomName:'{"text":"Guardia de Hierro II","color":"red"}',Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.attackDamage",Base:8.0d}],ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:iron_leggings",Count:1b},{id:"minecraft:iron_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],HandItems:[{id:"minecraft:iron_sword",Count:1b},{}],DeathLootTable:"economia_op:entities/guardia_debil"},Delay:20}
setblock ~3 ~1 ~2 spawner{SpawnData:{id:"minecraft:skeleton",CustomName:'{"text":"Arquero de Hierro II","color":"brown"}',Health:40.0f,Attributes:[{Name:"generic.maxHealth",Base:40.0d},{Name:"generic.attackDamage",Base:8.0d}],ArmorItems:[{id:"minecraft:chainmail_boots",Count:1b},{id:"minecraft:chainmail_leggings",Count:1b},{id:"minecraft:chainmail_chestplate",Count:1b},{id:"minecraft:chainmail_helmet",Count:1b}],HandItems:[{id:"minecraft:bow",Count:1b},{}],DeathLootTable:"economia_op:entities/guardia_debil"},Delay:20}

# Spawners para enemigos medianos (husk/esqueleto de nieve)
setblock ~ ~3 ~-2 spawner{SpawnData:{id:"minecraft:husk",CustomName:'{"text":"Conquistador del Desierto","color":"yellow"}',Health:80.0f,Attributes:[{Name:"generic.maxHealth",Base:80.0d},{Name:"generic.attackDamage",Base:12.0d},{Name:"generic.movementSpeed",Base:0.35d}],ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:diamond_leggings",Count:1b},{id:"minecraft:iron_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],HandItems:[{id:"minecraft:iron_axe",Count:1b},{}],DeathLootTable:"economia_op:entities/conquistador_medio"},Delay:20}
setblock ~ ~3 ~2 spawner{SpawnData:{id:"minecraft:skeleton",CustomName:'{"text":"Esqueleto de Nieve Anciano","color":"aqua"}',Health:80.0f,Attributes:[{Name:"generic.maxHealth",Base:80.0d},{Name:"generic.attackDamage",Base:12.0d}],ArmorItems:[{id:"minecraft:iron_boots",Count:1b},{id:"minecraft:iron_leggings",Count:1b},{id:"minecraft:diamond_chestplate",Count:1b},{id:"minecraft:iron_helmet",Count:1b}],HandItems:[{id:"minecraft:bow",Count:1b},{}],DeathLootTable:"economia_op:entities/conquistador_medio"},Delay:20}

# Boss spawner (centro del dungeon)
setblock ~ ~5 ~ spawner{SpawnData:{id:"minecraft:iron_golem",CustomName:'{"text":"Golem de los Cielos","color":"gold","bold":true}',Health:200.0f,Attributes:[{Name:"generic.maxHealth",Base:200.0d},{Name:"generic.attackDamage",Base:20.0d},{Name:"generic.movementSpeed",Base:0.3d}],DeathLootTable:"economia_op:entities/golem_boss"},Delay:100}

# Decoración adicional
setblock ~ ~8 ~ beacon{BeaconPreset:2b}
setblock ~ ~7 ~ iron_block
setblock ~ ~6 ~ iron_block