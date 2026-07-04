execute if score @s trade matches 1 run function economia_op:transferencias/iniciar_trade
execute if score @s trade matches 2 run function economia_op:transferencias/aceptar_trade
scoreboard players set @s trade 0
scoreboard players enable @s trade
