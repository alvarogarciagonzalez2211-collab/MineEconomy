# Verificar si el dungeon está completado (todos los mobs muertos)

execute unless entity @e[tag=guardia_debil] run scoreboard players set @s guardias_muertos 1
execute unless entity @e[tag=conquistador] run scoreboard players set @s conquistadores_muertos 1
execute unless entity @e[tag=golem_boss] run scoreboard players set @s boss_muerto 1

execute if score @s guardias_muertos matches 1 run scoreboard players operation @s temp_check = @s conquistadores_muertos
execute if score @s temp_check matches 1 run scoreboard players operation @s temp_check = @s boss_muerto
execute if score @s temp_check matches 1 run function economia_op:dungeons/reward