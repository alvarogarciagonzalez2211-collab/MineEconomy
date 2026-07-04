# Venta de drops de enemigos personalizados
# Los drops tienen: custom_drop:1b y CustomModelData único

scoreboard players set @s temp_pago 0

# Detectar drops por CustomModelData único
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:1}}]}] run scoreboard players add @s temp_pago 250
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:2}}]}] run scoreboard players add @s temp_pago 100
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:3}}]}] run scoreboard players add @s temp_pago 500
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:4}}]}] run scoreboard players add @s temp_pago 200
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:5}}]}] run scoreboard players add @s temp_pago 2000
execute if entity @s[nbt={Inventory:[{tag:{custom_drop:1b,CustomModelData:6}}]}] run scoreboard players add @s temp_pago 5000

# Aplicar pago
scoreboard players operation @s dinero += @s temp_pago

# Limpiar todos los drops personalizados
clear @s #minecraft:all{custom_drop:1b} 0

# Mensajes
execute if entity @s[score_temp_pago=1..] run tellraw @s ["",{"text":"Has vendido drops por ","},{"score":{"name":"@s","objective":"temp_pago"}},{"text":"$","color":"green"}]
execute unless entity @s[score_temp_pago=1..] run tellraw @s {"text":"No tienes drops personalizados para vender.","color":"red"}

scoreboard players set @s temp_pago 0