# Datapack Economía OP

Este datapack añade un sistema de economía, tienda, transferencias entre jugadores, drop crafting OP y una base para dungeons personalizados en Minecraft Java 1.21+.

## Instalación

1. Copia la carpeta del datapack en tu carpeta de mundos:
   - Windows: `%appdata%\.minecraft\saves\<mundo>\datapacks`
2. Asegúrate de que la carpeta raíz tenga un archivo `pack.mcmeta`.
3. Entra al mundo y ejecuta:
   - `/reload`
   - `/function economia_op:init/load`

## Uso básico

### Comandos del usuario

- `/trigger tienda set 1`
  - Abre la tienda desde el inventario del jugador.
- `/trigger abrir_tienda set 1`
  - Alias alternativo para abrir la tienda.
- `/trigger pagar set <cantidad>`
  - Paga a un jugador cercano.
- `/trigger pay set <cantidad>`
  - Envía dinero al jugador más cercano usando el sistema de pagos del datapack.
- `/trigger trade set 1`
  - Envía una propuesta de intercambio al jugador cercano.
- `/trigger trade set 2`
  - Acepta la propuesta pendiente de intercambio.
- `/trigger vender_drops set 1`
  - Vende los drops personalizados que tengas en el inventario.
- `/trigger generar_trial set 1`
  - Genera un Trial Chamber en tu posición (cooldown 30 minutos).

Además, el datapack incluye funciones rápidas para invocarlas desde el propio datapack:
- `/function economia_op:comandos/tienda`
- `/function economia_op:comandos/pay`
- `/function economia_op:comandos/trade`
- `/function economia_op:comandos/vender_drops`
- `/function economia_op:dungeons/generar_trial` - Genera un Trial Chamber 15x10x15 con enemigos y cofre de recompensa
- `/function economia_op:enemigos/spawn_debil` - Invoca un Guardia de Hierro (zombie con armadura)
- `/function economia_op:enemigos/spawn_medio` - Invoca un Conquistador del Desierto (husk)
- `/function economia_op:enemigos/spawn_medio_hielo` - Invoca un Esqueleto de Nieve Anciano
- `/function economia_op:enemigos/spawn_boss` - Invoca un Golem de los Cielos
- `/function economia_op:enemigos/spawn_boss_polar` - Invoca un Oso de Hielo Ancestral
- `/function economia_op:enemigos/spawn_boss_devastador` - Invoca un Devastador de la Arena

> En servidores vanilla, los comandos de usuario se exponen como triggers. Si tu servidor permite aliases o comandos personalizados, puedes mapear `/tienda`, `/pay` y `/trade` a esas funciones para que queden exactamente como comandos propios.

### Sistema de dinero

- El dinero se gestiona mediante scoreboards.
- Se muestra en la action bar del jugador.
- El objetivo principal es `dinero`.

## Tienda

La tienda está organizada en menús por cofres con varias categorías:

- Consumibles
- Bloques y recursos
- Dungeons y retos
- Endgame y prestigio

### Cómo comprar

1. Abre la tienda con `/trigger tienda set 1`.
2. Usa los ítems del cofre para navegar.
3. Haz clic en el artículo que quieras comprar.
4. Cada compra es de un solo objeto. Si quieres comprar varios, repite la compra varias veces.
5. Si tienes suficiente dinero, se te entregará el objeto y se descontará el coste.

### Recomendaciones económicas

- No conviertas recursos básicos en fuente infinita de monedas.
- Los diamantes no se venden por monedas.
- La única venta de ingresos recomendada son los drops de enemigos personalizados.
- Usa los dungeons como contenido de riesgo, no como granja automática.
- Los objetos de late game son más caros para mantener la progresión lenta y clara.

## Drop crafting OP

El datapack incluye recetas de drop crafting para objetos OP usando:

- Estrella del Nether
- Manzana Dorada Encantada
- El ítem base correspondiente

### Objetos incluidos

- **Espada de los Caídos** (CMD 1): Sharpness VII, Fire Aspect III, Sweeping IV, Unbreaking V
- **Pico de las Profundidades** (CMD 2): Efficiency VII, Fortune V, Mending, Unbreaking V
- **Hacha del Éxodo** (CMD 3): Efficiency VII, Sharpness VII, Mending, Unbreaking V
- **Hoz de la Cosecha** (CMD 4): Efficiency VII, Fortune V, Mending, Unbreaking V
- **Pala de los Cimientos** (CMD 5): Efficiency VII, Silk Touch, Mending, Unbreaking V
- **Arco de la Tempestad** (CMD 6): Power VII, Punch III, Infinity, Flame, Unbreaking V
- **Casco del Guardián** (CMD 7): Protection V, Unbreaking V, +2 HP bonus
- **Coraza del Guardián** (CMD 11): Protection V, Unbreaking V, +2 HP bonus
- **Pantalones del Guardián** (CMD 9): Protection V, Unbreaking V, +2 HP bonus
- **Botas del Guardián** (CMD 10): Protection V, Feather Falling V, Unbreaking V, +2 HP bonus

## Implementación de dungeons personalizados

Para integrar dungeons personalizados:

1. Crea un área de dungeon con enemigos especiales o un jefe.
2. Añade una condición de victoria o completado.
3. Otorga dinero al jugador cuando finalice el dungeon.
4. Usa un cooldown o un límite por jugador para evitar que se convierta en granjeo.

### Ejemplo de flujo recomendado

- El jugador entra a la instancia.
- Completa el dungeon o derrota al jefe.
- Se le da una recompensa de monedas.
- Se marca un cooldown para que no pueda repetirlo indefinidamente.

## Recomendaciones de balance

- Usa recompensas de 400 a 1,200 monedas por dungeon medio.
- Usa recompensas más altas solo para retos excepcionales.
- Mantén los spawners y los accesos a dungeons como contenido raro y limitado.

## Generación Masiva de Enemigos

### Enemigos Débiles (Drop Básico - 250 monedas)
- **Guardia de Hierro**: Zombie con armadura de hierro y espada. 40 HP, 8 daño.
- **Arquero de Hierro**: Esqueleto con armadura de malla y arco. 40 HP, 8 daño.
- **Drop Rate**: 25% chance para drop valioso (250 monedas) → Fragmento de Guardia
- **Drop Rate**: 50% chance para drop menor (100 monedas) → Escama de Guardia

### Enemigos Medianos (Drop Mejor - 500 monedas)
- **Conquistador del Desierto**: Husk con armadura reforzada. 80 HP, 12 daño, más lento pero fuerte.
- **Esqueleto de Nieve Anciano**: Esqueleto con armadura de diamante. 80 HP, 12 daño, resistencia acuática.
- **Drop Rate**: 40% chance para drop valioso (500 monedas) → Corazón de Conquistador
- **Drop Rate**: 65% chance para drop menor (200 monedas) → Troción de Conquistador

### Boss (Mejor Recompensa - 2000 monedas + chance 25% Heart of the Sea - 5000 monedas)
- **Golem de los Cielos**: Golem de hierro gigante. 200 HP, 20 daño, velocidad reducida.
- **Oso de Hielo Ancestral**: Oso polar anciano. 200 HP, 20 daño, invulnerable a debilidad de hielo.
- **Devastador de la Arena**: Ravager modificado. 200 HP, 20 daño, armadura adicional.
- **Drop Rate**: 75% chance para drop valioso (2000 monedas) → Núcleo de Golem
- **Drop Rate**: 25% chance para Heart of the Sea (5000 monedas) → Corazón de Golem

Los drops tienen CustomModelData único y nombres distintivos para prevenir venta de items no dropeados por mobs.

## Trial Chambers

Los Trial Chambers se generan con:
- Estructura de piedra (15x10x15 bloques)
- 4 spawners de enemigos débiles (Guardias)
- 2 spawners de enemigos medianos (Conquistadores)
- 1 spawner de boss (Golem de los Cielos)
- Cooldown de 30 minutos por jugador
- Barra de vida visible durante el combate con el boss

Para generar un Trial Chamber: `/function economia_op:dungeons/generar_trial`

## Notas técnicas

- El datapack está pensado para Minecraft Java 1.21+.
- El sistema de tienda está basado en cofres y funciones de datapack.
- Para una integración más avanzada, puedes enlazar la apertura a advancements o a un bloque especial.
