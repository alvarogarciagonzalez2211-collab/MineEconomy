execute as @a[scores={trade_pending=1}] if score @s trade_pending matches 1 run tellraw @s {"text":"No tienes una propuesta pendiente.","color":"red"}
execute as @a[scores={trade_pending=1}] if score @s trade_pending matches 1 run scoreboard players set @s trade_pending 0
