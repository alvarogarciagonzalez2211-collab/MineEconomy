execute as @a run function economia_op:sistema_dinero/mostrar_hud
scoreboard players enable @a shop
scoreboard players enable @a pagar
scoreboard players enable @a abrir_tienda
scoreboard players enable @a tienda
scoreboard players enable @a vender_drops
scoreboard players enable @a pay
scoreboard players enable @a trade
execute as @a[scores={shop=1..}] run function economia_op:tienda/evaluar_compra
execute as @a[scores={pagar=1..}] run function economia_op:transferencias/procesar_pago
execute as @a[scores={abrir_tienda=1..}] at @s run function economia_op:tienda/abrir_tienda
execute as @a[scores={abrir_tienda=1..}] run scoreboard players set @s abrir_tienda 0
execute as @a[scores={tienda=1..}] at @s run function economia_op:tienda/abrir_tienda
execute as @a[scores={tienda=1..}] run scoreboard players set @s tienda 0
execute as @a[scores={vender_drops=1..}] run function economia_op:tienda/vender_drops
execute as @a[scores={vender_drops=1..}] run scoreboard players set @s vender_drops 0
execute as @a[scores={pay=1..}] run function economia_op:transferencias/procesar_pay
execute as @a[scores={trade=1..}] at @s run function economia_op:transferencias/abrir_trade
execute as @a[scores={trade=1..}] run scoreboard players set @s trade 0
execute as @a run function economia_op:items/escanear_suelo
scoreboard players enable @a generar_trial
execute as @a[scores={generar_trial=1..}] at @s run function economia_op:dungeons/generar_trial
execute as @a[scores={generar_trial=1..}] run scoreboard players set @s generar_trial 0
execute as @a run function economia_op:dungeons/tick
execute as @a run function economia_op:enemigos/tick
