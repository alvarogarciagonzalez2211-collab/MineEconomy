tag @s add pago_emisor
scoreboard players operation @s dinero -= @s temp_pago
execute as @p[distance=0.1..5,limit=1,sort=nearest] run scoreboard players operation @s dinero += @a[tag=pago_emisor,limit=1] temp_pago
execute as @s run tellraw @s [{"text":"Has pagado ","color":"green"},{"score":{"name":"@s","objective":"temp_pago"},"color":"gold"},{"text":" monedas.","color":"green"}]
execute as @p[distance=0.1..5,limit=1,sort=nearest] run tellraw @s [{"text":"Has recibido ","color":"green"},{"score":{"name":"@a[tag=pago_emisor,limit=1]","objective":"temp_pago"},"color":"gold"},{"text":" monedas.","color":"green"}]
tag @s remove pago_emisor
