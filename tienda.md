# Diseño de Sistema de Tienda por Cofres y Balance Económico para Minecraft

Este documento detalla la arquitectura técnica para implementar un **Menú de Cofre multipágina** mediante un datapack vanilla y presenta un **catálogo económico equilibrado**. Los objetos y precios sugeridos aquí están diseñados bajo la estrategia de "Sumideros de Dinero" (Money Sinks) y de "Fuentes de Ingreso por Contenido" para evitar la inflación masiva, reforzar la progresión y asegurar que el comercio complemente la supervivencia sin sustituir el esfuerzo del juego.

---

## 1. Arquitectura del Menú de Cofres Multipágina (Datapack)

Para dividir una tienda en secciones (ej. Armas, Bloques, Útiles) sin plugins, se utiliza el método del **Cofre Virtual Centralizado**. 

### El Truco Técnico:
1. Se genera una sala oculta e indestructible en el mundo (en los *spawn chunks*) donde colocas varios cofres físicos (o barriles), uno para cada sección de la tienda (Cofre Principal, Sección Armas, Sección Consumibles, etc.).
2. Cada slot del cofre contiene un ítem decorativo que representa una opción o un producto.
3. Cuando un jugador interactúa con la tienda, el datapack lo teletransporta temporalmente sobre el cofre correspondiente de forma invisible, o abre el contenedor usando entidades de interacción. 
4. **El sistema de navegación:** En cada sub-cofre, el último slot (slot 26) contiene una Flecha llamada `"<- Volver al Menú Principal"`. Si el datapack detecta que el jugador mueve esa flecha, limpia el inventario del cofre actual y copia el contenido del Cofre Principal usando el comando `/item copy`.

---

## 2. Catálogo de Tienda Balanceado (Anti-Inflación)

**Línea Base de la Economía:**
* **Ingreso Estándar:** 1 Diamante vendido al banco = **100 Monedas**.
* **Ingreso por Monstruo Personalizado:** 1 Alma Mutante = **50 Monedas**.
* **Ingreso por Dungeon/Fin de Reto:** 1 Sala de Dungeon completada = **400 a 1,200 Monedas** según dificultad.
* **Ingreso por Jefe Personalizado:** 1 Derrota de jefe = **2,000 a 4,000 Monedas** si el reto es excepcional.

### Sección A: Consumibles y Utilidad (Sumideros de Dinero Principales)
*Estos objetos desaparecen al usarse. Son los más importantes de la tienda porque destruyen el dinero en circulación, evitando que los jugadores acumulen millones infinitamente.*

| Objeto | ID de Minecraft | Precio de Compra | Justificación Económica |
| :--- | :--- | :--- | :--- |
| **Cohetes de Fuegos Artificiales (x64)** | `firework_rocket` | 150 Monedas | Consumo constante para Elytras. Evita que la pólvora de granjas sature el mercado. |
| **Manzana Dorada** | `golden_apple` | 300 Monedas | Utilidad alta en combate (PVP/PVE). Precio moderado para motivar su gasto. |
| **Manzana Dorada Encantada** | `enchanted_golden_apple` | 3,500 Monedas | Objeto no renovable en Minecraft vanilla. Su precio equivale a 35 diamantes; un lujo justo. |
| **Tótem de la Inmortalidad** | `totem_of_undying` | 2,000 Monedas | Evita la frustración de perder equipo, pero tiene un costo severo para que morir siga pesando. |
| **Frasco con Experiencia (x64)** | `experience_bottle` | 400 Monedas | Permite reparar equipo con Mending cómodamente sin regalar niveles gratis. |
| **Perla de Ender (x16)** | `ender_pearl` | 100 Monedas | Movilidad básica. Precio bajo para incentivar el dinamismo en el juego. |

### Sección B: Recursos Exóticos y Bloques Sostenibles
*Bloques que son tediosos de conseguir o requieren explorar miles de bloques en el End/Nether. Comprarlos ahorra tiempo de viaje pero no destruye la experiencia de minar en el Overworld.*

| Objeto | ID de Minecraft | Precio de Compra | Justificación Económica |
| :--- | :--- | :--- | :--- |
| **Caja de Shulker (Vacía)** | `shulker_box` | 1,200 Monedas | Expansión de inventario esencial en el juego avanzado. Requiere el esfuerzo equivalente a 12 diamantes. |
| **Esponja Húmeda** | `sponge` | 250 Monedas | Objeto limitado a monumentos oceánicos. Facilita construcciones acuáticas sin romper mecánicas. |
| **Bloque de Cuarzo del Nether (x64)** | `quartz_block` | 150 Monedas | Muy codiciado por constructores. Previene la destrucción masiva del Nether por minería estática. |
| **Terracota Glaseada / Barro (x64)** | `glazed_terracotta` | 80 Monedas | Bloques puramente estéticos. Precios bajos para fomentar la creatividad en la base de los jugadores. |
| **Arena de Almas (x64)** | `soul_sand` | 120 Monedas | Necesaria para ascensores de agua y cultivos de verrugas. Ahorra viajes molestos al Nether. |

### Sección C: Equipo, Prestigio y Fin del Juego (Endgame)
*Precios extremadamente altos. Si estos objetos son baratos, los jugadores dejarán de minar, de usar la mesa de herrería y el juego perderá su propósito en dos días.*

| Objeto | ID de Minecraft | Precio de Compra | Justificación Económica |
| :--- | :--- | :--- | :--- |
| **Plantilla de Mejora de Netherite** | `netherite_upgrade_smithing_template` | 6,000 Monedas | **Crítico:** En la 1.20+ duplicar plantillas cuesta 7 diamantes. Comprarla debe ser un logro de juego tardío. |
| **Fragmento de Eco** | `echo_shard` | 1,500 Monedas | Exclusivo de las Ciudades Antiguas. Necesario para la Brújula de Recuperación. Mantiene el riesgo del Warden. |
| **Faro Mágico (Beacon)** | `beacon` | 10,000 Monedas | Evita tener que farmear decenas de Wither Skeletons, pero el precio requiere una cantidad colosal de bajas de Monstruos Personalizados. |
| **Caparazón de Tortuga** | `turtle_scute` | 400 Monedas | El farmeo de tortugas es lento y aburrido; comprar el casco de respiración es una alternativa sana. |
| **Disco de Música (C418 - Otherside)** | `music_disc_otherside` | 2,500 Monedas | Objeto puramente cosmético y coleccionable. Un sumidero perfecto para jugadores ricos que ya tienen todo. |

### Sección D: Dungeons, Jefes y Spawners de Ingreso (No Farmables)
*Estas opciones no deben ser una fuente infinita de dinero. Su objetivo es que el jugador obtenga recompensas por explorar, arriesgarse y completar retos, no por dejar un spawner encendido toda la noche.*

| Objeto / Contenido | Tipo | Precio de Compra / Uso | Justificación Económica |
| :--- | :--- | :--- | :--- |
| **Llave de Santuario** | Consumible | 1,200 Monedas | Abre una instancia única de dungeon. Evita que el contenido sea gratis. |
| **Spawner de Guardián de las Ruinas** | Recurso de dungeon | 3,500 Monedas | Activa un reto de elite de bajo número de spawns, con recompensas de dinero por completar la sala. |
| **Spawner de Cazador del Abismo** | Recurso de dungeon | 5,000 Monedas | Ideal para mazmorras personalizadas de alto riesgo; recompensa con monedas y objetos raros. |
| **Pacto de Invocación de Jefe** | Consumible | 6,500 Monedas | Permite invocar un jefe único. No es repetible en corto tiempo y debe usarse con moderación. |
| **Fragmento de Corazón de Dungeon** | Recurso de progreso | 900 Monedas | Material de progreso para desbloquear recompensas especiales o accesos a salones secretos. |

> Recomendación: cada dungeon o jefe completado debería otorgar entre 400 y 1,200 monedas en función de la dificultad, y nunca más de una vez por ventana de tiempo razonable para no convertirlo en un método de generación automática de riqueza.

---

## 3. Reglas de Oro para Mantener los Precios Estables

Para evitar que tu sistema de menús sufra de hiperinflación a las pocas semanas de abrir el servidor, el datapack debe auditar estas cuatro condiciones:

1.  **Prohibido vender recursos infinitos:** Nunca permitas que la tienda *compre* (dé dinero a cambio de) hierro, oro, esmeraldas, caña de azúcar o pólvora. Si los jugadores pueden vender esto, las granjas automáticas generarán dinero infinito por el simple hecho de dejar la computadora encendida por la noche.
2.  **El Ratio de Conversión 3:1:** Si permites comprar y vender el mismo ítem (ej. Diamantes), el precio de compra siempre debe ser al menos el triple que el precio de venta. Si vendes un diamante por 100, comprarlo debe costar mínimo 300. Esto evita bucles comerciales donde los jugadores ganen dinero por error de redondeo o fluctuaciones.
3.  **Monitoreo del Tabulador:** Usa el scoreboard lateral para vigilar el dinero acumulado. Si notas que la media de los jugadores supera las 50,000 monedas, añade un nuevo "Sumidero de Dinero" estético de alto valor (como cabezas de dragón o patrones de armadura raros) para retirar el excedente del mercado.
4.  **No farmear spawners ni dungeons:** Los spawners de enemigos difíciles deben ser un contenido de riesgo, no una máquina de ingresos. Cada dungeon o invocación debe tener un cooldown, un límite de uso por jugador o una recompensa por instancia única para que no se conviertan en un granjeo repetitivo.