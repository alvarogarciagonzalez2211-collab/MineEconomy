# Guía de Uso del Datapack Economía OP

## 1. Instalación y primer arranque

1. El datapack ya debe estar copiado en la carpeta del mundo en la ruta de datapacks.
2. Entra al mundo y ejecuta:
   - `/reload`
   - `/function economia_op:init/load`
3. Si acabas de entrar por primera vez, el datapack inicializará tu saldo y habilitará los triggers automáticamente.
4. Si un jugador entra después de haber cargado el datapack, también se inicializa su saldo al entrar.

> No necesitas crear manualmente scoreboards ni activar nada extra. El datapack lo hace al cargar.

## 2. Cómo funciona la economía

### Dinero y HUD
- El dinero del jugador se gestiona con un objetivo llamado `dinero`.
- El saldo se muestra en la action bar del jugador.
- Al empezar, cada jugador tiene saldo 0.

### Formas principales de ganar dinero
- Completar dungeons o trial chambers.
- Vender drops personalizados de enemigos.
- Recibir pagos o transferencias de otros jugadores.

### Formas recomendadas de gastar dinero
- Comprar objetos útiles en la tienda.
- Adquirir recursos o consumibles para progresar.
- Gastar en contenido de riesgo como dungeons, retos o recompensas de alto valor.

## 3. Comandos principales para jugadores

### Abrir la tienda
- `/trigger tienda set 1`
- `/trigger abrir_tienda set 1`

Ambos abren la tienda principal. La tienda se usa navegando por sus ítems y haciendo clic en los productos.

### Pagar dinero a otro jugador
- `/trigger pagar set <cantidad>`
- `/trigger pay set <cantidad>`

El pago se realiza al jugador más cercano, dentro del rango del datapack. Si no hay un jugador cercano, la transferencia no se ejecuta.

### Intercambiar con otro jugador
- `/trigger trade set 1` - Enviar una propuesta de intercambio al jugador cercano.
- `/trigger trade set 2` - Aceptar una propuesta pendiente.

### Vender drops personalizados
- `/trigger vender_drops set 1`

Vende todos los drops personalizados que tengas en el inventario. El valor depende del CustomModelData del item.

### Generar un Trial Chamber
- `/trigger generar_trial set 1`

Genera un dungeon de prueba en tu posición. Tiene cooldown de 30 minutos por jugador.

## 4. Cómo usar la tienda

La tienda está pensada para comprarse objetos de forma directa desde el menú del datapack.

### Qué debes hacer
1. Abre la tienda con `/trigger tienda set 1` o `/trigger abrir_tienda set 1`.
2. Usa los ítems del menú para elegir la categoría o producto.
3. Haz clic en el artículo que quieras comprar.
4. Si tienes suficiente dinero, el objeto se te entregará y se descontará su precio.
5. Si no tienes suficiente dinero, la compra no se realizará.

### Categorías de la tienda
- Consumibles: manzanas doradas, pociones, tótems y objetos de utilidad.
- Bloques y recursos: materiales decorativos, recursos y bloques útiles.
- Dungeons y retos: contenido de alto riesgo y progresión.
- Endgame y prestigio: objetos raros o de alto valor para jugadores avanzados.

### Importante sobre la tienda
- Cada compra suele ser de un único objeto.
- Si quieres comprar varias unidades, repite el proceso varias veces.
- La tienda está diseñada para ser un sumidero de dinero y no una fuente infinita de riqueza.

## 5. Drop crafting OP

El datapack incluye un sistema de crafting por drops para crear items OP.

### Receta básica
Coloca en el suelo, en este orden:
1. Estrella del Nether
2. Manzana Dorada Encantada
3. El item base correspondiente

### Items disponibles
| Item | CMD | Nombre | Encantamientos |
|------|-----|--------|----------------|
| Espada | 1 | Espada de los Caídos | Sharpness VII, Fire Aspect III, Sweeping IV, Unbreaking V |
| Pico | 2 | Pico de las Profundidades | Efficiency VII, Fortune V, Mending, Unbreaking V |
| Hacha | 3 | Hacha del Éxodo | Efficiency VII, Sharpness VII, Mending, Unbreaking V |
| Hoz | 4 | Hoz de la Cosecha | Efficiency VII, Fortune V, Mending, Unbreaking V |
| Pala | 5 | Pala de los Cimientos | Efficiency VII, Silk Touch, Mending, Unbreaking V |
| Arco | 6 | Arco de la Tempestad | Power VII, Punch III, Infinity, Flame, Unbreaking V |
| Casco | 7 | Casco del Guardián | Protection V, Unbreaking V, +2 HP |
| Peto | 8 | Peto del Guardián | Protection V, Unbreaking V, +2 HP |
| Pantalones | 9 | Pantalones del Guardián | Protection V, Unbreaking V, +2 HP |
| Botas | 10 | Botas del Guardián | Protection V, Feather Falling V, Unbreaking V, +2 HP |
| Coraza | 11 | Coraza del Guardián | Protection V, Unbreaking V, +2 HP |

## 6. Drops de enemigos y venta

Los drops personalizados tienen un CustomModelData único y se pueden vender por monedas.

### Valores actuales de venta
- CustomModelData 1: Fragmento de Guardia - 250 monedas
- CustomModelData 2: Escama de Guardia - 100 monedas
- CustomModelData 3: Corazón de Conquistador - 500 monedas
- CustomModelData 4: Troción de Conquistador - 200 monedas
- CustomModelData 5: Núcleo de Golem - 2000 monedas
- CustomModelData 6: Corazón de Golem - 5000 monedas

### Importante
- Los items sin CustomModelData no se venden como drops.
- No todos los enemigos dropean items; la probabilidad existe.

## 7. Trial Chambers o dungeons

### Generar un Trial Chamber
- `/trigger generar_trial set 1`
- Genera un dungeon de 15x10x15 bloques en tu posición.
- Tiene cooldown de 30 minutos por jugador.

### Enemigos del trial
| Tipo | Enemigo | HP | Daño | Drop |
|------|---------|----|------|------|
| Débil | Guardia de Hierro | 40 | 8 | Fragmento de Guardia (250 monedas) |
| Débil | Arquero de Hierro | 40 | 8 | Fragmento de Guardia (250 monedas) |
| Mediano | Conquistador del Desierto | 80 | 12 | Corazón de Conquistador (500 monedas) |
| Mediano | Esqueleto de Nieve Anciano | 80 | 12 | Corazón de Conquistador (500 monedas) |
| Boss | Golem de los Cielos | 200 | 20 | Núcleo de Golem (2000 monedas) / Corazón de Golem (5000 monedas) |

### Recompensa por completar el dungeon
- 10,000 monedas.
- 10 lingotes de oro.
- Se otorga al matar a todos los enemigos del dungeon.

## 8. Notas importantes

- El datapack está pensado para Minecraft Java 1.21+.
- La tienda y la economía están pensadas para que el dinero se gaste y no se convierta en un recurso infinito.
- Si vas a usar aliases o comandos personalizados en tu servidor, puedes mapear los triggers del datapack a comandos propios.
- Para administradores, los comandos internos del datapack también están disponibles, pero en la práctica no hace falta usarlos para jugar.