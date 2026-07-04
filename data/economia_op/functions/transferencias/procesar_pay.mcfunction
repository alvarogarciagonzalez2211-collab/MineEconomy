execute store result score @s temp_pago run scoreboard players get @s pay
execute if score @s dinero >= @s temp_pago run function economia_op:transferencias/ejecutar_pago
execute if score @s dinero < @s temp_pago run tellraw @s {"text":"No tienes suficiente dinero para pagar.","color":"red"}
scoreboard players set @s pay 0
scoreboard players enable @s pay
