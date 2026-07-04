# Tick de enemigos - actualiza bossbar y lógica
# Se ejecuta cada tick del datapack

# Mostrar bossbar a jugadores cercanos al boss
execute as @e[tag=golem_boss] at @s run bossbar set boss_trial players @a[distance=..30]

# Actualizar bossbar si hay un boss activo
execute as @e[tag=golem_boss] run function economia_op:enemigos/bossbar_update