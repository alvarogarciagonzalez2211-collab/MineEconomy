# Recompensa por completar el dungeon
give @s gold_ingot{precio:1000,precio_total:1000,custom_drop:1b} 10
scoreboard players add @s dinero 10000
bossbar set boss_trial players
title @s title {"text":"¡Dungeon Completado!","color":"gold","bold":true}
title @s subtitle {"text":"Has recibido 10,000 monedas","color":"yellow"}
scoreboard players set @s dungeon_active 0
scoreboard players set @s guardias_muertos 0
scoreboard players set @s conquistadores_muertos 0
scoreboard players set @s boss_muerto 0