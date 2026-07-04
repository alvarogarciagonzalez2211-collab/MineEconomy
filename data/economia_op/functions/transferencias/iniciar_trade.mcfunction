tag @s add economia_trade_emisor
execute as @p[distance=0.1..5,limit=1,sort=nearest,tag=!economia_trade_emisor] at @s run function economia_op:transferencias/ejecutar_trade
tag @s remove economia_trade_emisor
