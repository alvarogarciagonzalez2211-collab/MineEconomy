# Tick de dungeons - maneja cooldown
execute as @a[scores={dungeon_cooldown=1..}] run scoreboard players remove @s dungeon_cooldown 1
execute as @a[scores={dungeon_active=1}] at @s run function economia_op:dungeons/check_completion