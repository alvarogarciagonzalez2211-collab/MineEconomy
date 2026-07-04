tellraw @a [{"text":"[Trade] ","color":"gold"},{"selector":"@p[tag=economia_trade_emisor]","color":"yellow"},{"text":" quiere intercambiar contigo. Usa /trigger trade para aceptar.","color":"gray"}]
scoreboard players set @p[tag=economia_trade_emisor] temp_trade 1
