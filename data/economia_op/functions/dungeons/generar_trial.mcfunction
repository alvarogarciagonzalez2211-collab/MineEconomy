# Generación de Trial Chamber personalizado
# Uso: /function economia_op:dungeons/generar_trial
# Posición: El jugador ejecuta la función en la posición donde quiere generar el dungeon

execute unless score @s dungeon_cooldown matches 0.. run scoreboard players set @s dungeon_cooldown 0
execute unless entity @e[tag=golem_boss_bar] run function economia_op:enemigos/bossbar_init

execute if score @s dungeon_cooldown matches 0 run function economia_op:dungeons/construir_trial
execute if score @s dungeon_cooldown matches 0 run title @s title {"text":"Trial de Enemigos","color":"red","bold":true}
execute if score @s dungeon_cooldown matches 0 run scoreboard players set @s dungeon_active 1
execute if score @s dungeon_cooldown matches 0 run scoreboard players set @s guardias_muertos 0
execute if score @s dungeon_cooldown matches 0 run scoreboard players set @s conquistadores_muertos 0
execute if score @s dungeon_cooldown matches 0 run scoreboard players set @s boss_muerto 0
execute unless score @s dungeon_cooldown matches 0 run tellraw @s {"text":"Debes esperar ","color":"red","extra":[{"score":{"name":"@s","objective":"dungeon_cooldown"}},{"text":" ticks más.","color":"red"}]}

# Cooldown de 30 minutos (36000 ticks)
execute if score @s dungeon_cooldown matches 0 run scoreboard players set @s dungeon_cooldown 36000