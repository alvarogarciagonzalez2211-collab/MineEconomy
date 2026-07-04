# Especificación Técnica y Contexto para IA: Datapack de Economía e Ítems OP

Este documento sirve como base de conocimiento, arquitectura y guía de contexto para que un Agente de IA desarrolle un Datapack completo de economía, transferencias, tienda por chat e ítems personalizados de alto poder en Minecraft (Versión 1.21+).

---

## 1. Arquitectura General y Estructura de Archivos

El datapack debe seguir la estructura estándar de Minecraft 1.21+. El espacio de nombres (*namespace*) principal será `economia_op`.

```text
tu_datapack/
│
├── pack.mcmeta
└── data/
    ├── minecraft/
    │   └── tags/
    │       └── functions/
    │           ├── load.json
    │           └── tick.json
    │
    └── economia_op/
        └── functions/
            ├── init/
            │   └── load.mcfunction
            ├── core/
            │   └── tick.mcfunction
            ├── sistema_dinero/
            │   ├── mostrar_hud.mcfunction
            │   └── inicializar_jugador.mcfunction
            ├── tienda/
            │   ├── abrir_tienda.mcfunction
            │   └── comprar_diamante.mcfunction
            ├── transferencias/
            │   ├── procesar_pago.mcfunction
            │   └── habilitar_triggers.mcfunction
            └── items/
                ├── escanear_suelo.mcfunction
                └── craftear_equipo.mcfunction
```

---

## 2. El Sistema Económico Individual (Privacidad de Scoreboards)

### El Desafío Técnico
Por defecto, si usas `/scoreboard objectives setdisplay sidebar dinero`, todos los jugadores verán la misma lista con los jugadores con más dinero. Esto viola el requisito de que **el Jugador 1 solo vea su propio dinero y el Jugador 2 el suyo de forma totalmente privada**.

### La Solución
1.  Mantener el objetivo de tipo `dummy` de forma interna y silenciosa.
2.  **No usar** el comando `setdisplay sidebar`.
3.  Utilizar la **Action Bar** renderizada individualmente mediante un bucle. Cada jugador verá exclusivamente su puntuación mapeada mediante JSON.

### Código de Inicialización (`init/load.mcfunction`)
```minecraft
scoreboard objectives add dinero dummy "Dinero"
scoreboard objectives add shop trigger "Tienda"
scoreboard objectives add pagar trigger "Pagar a jugador cercano"
scoreboard objectives add temp_pago dummy
```

### Código de Renderizado Individual (`sistema_dinero/mostrar_hud.mcfunction`)
```minecraft
title @s actionbar [{"text":"Cartera: ","color":"gray"},{"score":{"name":"*","objective":"dinero"},"color":"gold"},{"text":"$","color":"green"}]
```

---

## 3. Sistema de Transferencias entre Jugadores

### Flujo de `/trigger pagar`
```minecraft
# En transferencias/procesar_pago.mcfunction
execute as @a[scores={pagar=1..}] run function economia_op:transferencias/verificar_y_transferir
```
Dentro de `verificar_y_transferir.mcfunction`:
```minecraft
execute store result score @s temp_pago run scoreboard players get @s pagar
execute if score @s dinero >= @s temp_pago run function economia_op:transferencias/ejecutar_transaccion
execute if score @s dinero < @s temp_pago run tellraw @s {"text":"No tienes suficiente dinero.","color":"red"}
scoreboard players set @s pagar 0
scoreboard players enable @s pagar
```

Dentro de `ejecutar_transaccion.mcfunction`:
```minecraft
execute scoreboard players operation @s dinero -= @s temp_pago
execute as @p[distance=0.1..5] run scoreboard players operation @s dinero += @p[distance=0.1..5] temp_pago
tellraw @s [{"text":"Has pagado ","color":"green"},{"score":{"name":"@s","objective":"temp_pago"},"color":"gold"},{"text":"$ al jugador cercano.","color":"green"}]
execute as @p[distance=0.1..5] run tellraw @s [{"text":"Has recibido ","color":"green"},{"score":{"name":"@p[distance=0.1..5]","objective":"temp_pago"},"color":"gold"},{"text":"$ de un jugador.","color":"green"}]
```

---

## 4. El Arsenal OP: Sistema de "Drop Crafting" (1.21+)

Los ítems OP están balanceados para ofrecer una gran ventaja sin arruinar la experiencia del juego. No se compran, se forjan arrojando ítems extremadamente raros al suelo.

### El Ritual de Crafteo
El jugador debe tirar al suelo, en el mismo bloque (radio de 1 bloque):
1. El ítem base (ej. Espada de Netherite).
2. Una Estrella del Nether (`minecraft:nether_star`).
3. Una Manzana Dorada Encantada (`minecraft:enchanted_golden_apple`).

**Lógica de Detección (en `items/escanear_suelo.mcfunction` ejecutado cada tick):**
```minecraft
# Escanear para la Espada
execute as @e[type=item,nbt={Item:{id:"minecraft:nether_star"}}] at @s if entity @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}] if entity @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_sword"}}] run function economia_op:items/craftear_espada
```

**Lógica de Crafteo (ej. `items/craftear_espada.mcfunction`):**
Se deben matar (`kill`) los 3 ítems del suelo, reproducir un sonido/partícula y hacer un `summon` del nuevo ítem OP.
```minecraft
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:nether_star"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:enchanted_golden_apple"}}]
kill @e[type=item,distance=..1,nbt={Item:{id:"minecraft:netherite_sword"}}]
particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0.1 10
playsound minecraft:block.anvil.use master @a ~ ~ ~ 1 1
# Summon de la espada (ver componente abajo)
```

### Balanceo y Sintaxis de Componentes (1.21+)

**IMPORTANTE PARA LA IA:** A partir de la 1.20.5+, las etiquetas NBT tradicionales no funcionan. Se usan Ítem Components de la siguiente forma para el comando `summon`.

#### 1. Espada de los Caídos (Filo 7, Inrompible 5, Filo Arrasador 4)
Excelente para limpiar zonas rápidamente, letal pero no aniquila jefes de 1 golpe.
```minecraft
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":7,"minecraft:unbreaking":5,"minecraft:sweeping_edge":4}},"minecraft:unbreakable":{},"minecraft:custom_name":'{"text":"Espada de los Caídos","color":"red","bold":true}'}}}
```

#### 2. Pico de las Profundidades (Eficiencia 7, Fortuna 4)
Pica a gran velocidad y asegura una economía sólida en recolección, pero el jugador aún debe minar.
```minecraft
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_pickaxe",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:efficiency":7,"minecraft:fortune":4,"minecraft:unbreaking":5}},"minecraft:custom_name":'{"text":"Pico de las Profundidades","color":"dark_purple","italic":false}'}}}
```

#### 3. Coraza del Guardián (Protección 6 + 1 Corazón Extra)
Incluye `attribute_modifiers` para añadir 2.0 puntos de vida máxima (1 corazón) al equiparse en el pecho, dándole valor pasivo sin volverlo inmortal.
```minecraft
summon item ~ ~ ~ {Item:{id:"minecraft:netherite_chestplate",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:protection":6,"minecraft:unbreaking":5}},"minecraft:attribute_modifiers":{modifiers:[{type:"minecraft:max_health",id:"coraza_health_buff",amount:2.0,operation:"add_value",slot:"chest"}]},"minecraft:custom_name":'{"text":"Coraza del Guardián","color":"gold"}'}}}
```

---

## 5. Lazo del Ciclo de Vida (`core/tick.mcfunction`)

Coordinación de todas las funciones atómicas, ejecutado 20 veces por segundo:

```minecraft
# 1. Action bar de Dinero
execute as @a run function economia_op:sistema_dinero/mostrar_hud

# 2. Habilitar triggers siempre
scoreboard players enable @a shop
scoreboard players enable @a pagar

# 3. Tienda (Si se deja habilitada para cosas básicas)
execute as @a[scores={shop=1..}] run function economia_op:tienda/evaluar_compra

# 4. Transferencias
execute as @a[scores={pagar=1..}] run function economia_op:transferencias/procesar_pago

# 5. Escáner de Drop Crafting
execute as @a run function economia_op:items/escanear_suelo
```
