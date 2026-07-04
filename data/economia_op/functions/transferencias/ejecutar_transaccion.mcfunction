scoreboard players operation @s dinero -= @s temp_pago
execute as @p[distance=0.1..5] run scoreboard players operation @s dinero += @p[distance=0.1..5] temp_pago
tellraw @s [{"text":"Has pagado ","color":"green"},{"score":{"name":"@s","objective":"temp_pago"},"color":"gold"},{"text":"$ al jugador cercano.","color":"green"}]
execute as @p[distance=0.1..5] run tellraw @s [{"text":"Has recibido ","color":"green"},{"score":{"name":"@p[distance=0.1..5]","objective":"temp_pago"},"color":"gold"},{"text":"$ de un jugador.","color":"green"}]
