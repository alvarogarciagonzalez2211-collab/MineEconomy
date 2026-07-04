execute store result score @s temp_pago run scoreboard players get @s pagar
execute if score @s dinero >= @s temp_pago run function economia_op:transferencias/ejecutar_transaccion
execute if score @s dinero < @s temp_pago run tellraw @s {"text":"No tienes suficiente dinero.","color":"red"}
scoreboard players set @s pagar 0
scoreboard players enable @s pagar
