scoreboard objectives add dinero dummy "Dinero"
scoreboard objectives add shop trigger "Tienda"
scoreboard objectives add pagar trigger "Pagar a jugador cercano"
scoreboard objectives add abrir_tienda trigger "Abrir tienda"
scoreboard objectives add tienda trigger "Abrir tienda"
scoreboard objectives add vender_drops trigger "Vender drops personalizados"
scoreboard objectives add pay trigger "Pagar dinero"
scoreboard objectives add trade trigger "Intercambiar"
scoreboard objectives add temp_pago dummy
scoreboard objectives add temp_venta dummy
scoreboard objectives add temp_trade dummy
scoreboard objectives add trade_pending dummy
scoreboard objectives add generar_trial trigger "Generar Trial Chamber"
scoreboard objectives add dungeon_cooldown dummy
scoreboard objectives add dungeon_active dummy
scoreboard objectives add guardias_muertos dummy
scoreboard objectives add conquistadores_muertos dummy
scoreboard objectives add boss_muerto dummy
scoreboard objectives add temp_check dummy

function economia_op:transferencias/habilitar_triggers
execute as @a run function economia_op:sistema_dinero/inicializar_jugador
