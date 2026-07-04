execute if score @s dinero matches 100.. run function economia_op:tienda/ejecutar_compra_diamante
execute unless score @s dinero matches 100.. run tellraw @s {"text":"No tienes suficiente dinero para comprar un diamante.","color":"red"}
