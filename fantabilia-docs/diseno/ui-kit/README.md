# UI Kit

Este documento reúne las reglas visuales de Fantabilia: colores, letra, componentes y medidas. Las láminas son la referencia para maquetar. [`tokens.css`](tokens.css) contiene los mismos valores en código.

La paleta sale de la [decisión 13](../../album/13-una-sola-paleta.md). Los avisos de spoilers y lugares sensibles aplican la [decisión 14](../../album/14-spoilers-y-lugares-sensibles.md).

## Índice

| Lámina | Contenido |
|---|---|
| [1. Colores](#1-colores) | Paleta, estados y tabla de contraste |
| [2. Letra](#2-letra) | Fuentes y escala tipográfica |
| [3. Botones](#3-botones) | Tipos, estados y tamaños |
| [4. Campos y opciones](#4-campos-y-opciones) | Formularios, casillas, interruptor y filtros |
| [5. Avisos y estados](#5-avisos-y-estados) | Avisos, estado del viaje, acceso, lugares sensibles y spoilers |
| [6. Tarjetas y piezas](#6-tarjetas-y-piezas) | Tarjetas, cabecera, pie y marcadores |
| [7. Medidas y movimiento](#7-medidas-y-movimiento) | Espaciado, esquinas, sombras, movimiento y rejilla |
| [8. Mapa](#8-mapa) | Colores de día y de noche |

## Principios

1. **El color nunca va solo.** Los avisos y errores llevan icono y texto.
2. **El oro no se usa como texto.** Sobre crema da un contraste de 2,09. Solo se usa como relleno con texto oscuro (7,17).
3. **Un único botón principal por pantalla.**
4. **Contraste AA en todo el texto** (4,5 o más) y 3 o más en bordes e iconos.
5. **Objetivos táctiles de 44 px como mínimo.**
6. **Sin modo oscuro.** Queda fuera del alcance del TFG.

## 1. Colores

![Colores](img/01-colores.png)

La ciruela lleva la estructura y las acciones. El oro destaca. La crema es el fondo, y la tinta es el texto. El vino se reserva para etiquetas y detalles pequeños, porque junto a la ciruela se confunde con facilidad para personas con daltonismo.

Todos los pares de la tabla de la lámina se han calculado con la fórmula de luminancia relativa de WCAG 2.2.

## 2. Letra

![Letra](img/02-letra.png)

**Fraunces** para títulos y **Inter** para todo lo demás. Se alojan en local (paquetes `@fontsource-variable`) para no depender de servidores externos ni enviar la IP de las personas usuarias a Google.

Texto mínimo de 14 px. Líneas de lectura de 70 caracteres como máximo.

## 3. Botones

![Botones](img/03-botones.png)

| Tipo | Cuándo |
|---|---|
| Principal | La acción clave de la pantalla: planear, guardar el viaje |
| Acento | Llamadas a la acción de portada y de campañas |
| Secundario | Alternativas junto a un principal |
| Enlace | Acciones de bajo peso dentro de un texto |

Un botón desactivado siempre se acompaña de un texto que explique por qué.

## 4. Campos y opciones

![Campos y opciones](img/04-campos.png)

- La etiqueta va siempre visible encima. El *placeholder* no sustituye a la etiqueta.
- El error combina borde rojo, icono y mensaje concreto.
- El interruptor «Modo sin spoilers» se muestra en la cabecera de cada obra y en el perfil.

## 5. Avisos y estados

![Avisos y estados](img/05-avisos.png)

- **Estado del viaje:** Deseado (oro), Planeado (ciruela) y Hecho (superficie con borde). Cada estado lleva su icono.
- **Acceso al lugar:** libre, restringido, propiedad privada y plató de estudio.
- **Lugar sensible:** se muestra la información, se indica que la escena se rodó allí y se aclara que no se recomienda viajar. No aparece en rutas ni en sugerencias de viaje.
- **Spoilers:** el contenido se oculta por defecto si el modo sin spoilers está activo. Se revela con un botón explícito.

## 6. Tarjetas y piezas

![Tarjetas y piezas](img/06-piezas.png)

- Los carteles usan proporción 3:4 y las fotos 16:10.
- Cada foto lleva debajo autor y licencia, tomados de la base de datos ([decisión 08](../../album/08-contenido-con-licencia-libre.md)).
- El globo 3D solo aparece desde el punto de corte `lg` (992 px). En móvil se navega por listas.

## 7. Medidas y movimiento

![Medidas y movimiento](img/07-medidas.png)

Los puntos de corte son 576, 768, 992 y 1200 px. Se definen en Tailwind, porque los suyos de serie son otros. El movimiento dura entre 150 y 250 ms y se desactiva con `prefers-reduced-motion`. La única excepción es el cambio de portada de las obras, que llega a 700 ms ([decisión 19](../../album/19-obras-y-guias.md)).

## 8. Mapa

Dos estilos: **día** para la vida real y **noche** para la historia. El color solo separa zonas; los nombres van siempre en una etiqueta con fondo ([decisión 22](../../album/22-el-planificador-y-su-mapa.md)).

| Pieza | Día | Noche |
|---|---|---|
| Agua | `#B7A3D0` | `#24153C` |
| Suelo | `#F4E8D8` | `#4A3563` |
| Edificios | `#E2CBB4` | `#5F4779` |
| Zonas verdes | `#D6D6B2` | `#3D3A5C` |
| Calles | `#FFFFFF` | `#7E659B` |
| Avenidas | `#EBC987` | `#B08A55` |
| Costa | `#7B5C9C` | `#8E6FB0` |
| Murallas y contornos destacados | `#8B3A5A` | `#D9A441` |

- **Parada:** círculo de oro con borde tinta y su número.
- **Sugerencia:** círculo con su ilustración y borde blanco.
- **Parada de otro día:** punto ciruela pequeño.
- **Ruta:** línea de puntos en oro sobre ciruela, en línea recta.

## Cómo se usan los tokens

[`tokens.css`](tokens.css) define variables `--fa-*`. Tailwind las recibe en un bloque `@theme`, que está comentado en el archivo porque la sintaxis depende de la versión que se instale. Está **por comprobar** cuando se cree el proyecto Angular. No se usa Bootstrap ([decisión 23](../../album/23-solo-tailwind.md)).

## Pendiente

- Añadir las piezas nuevas de las [pantallas elegidas](../wireframes/pantallas.md): portada en capas, comparador que se arrastra, portada de viaje, control del viaje, frase que se completa, ficha del mapa, etiqueta «Bloqueado» y tabla del panel.
- Probar la paleta con fotografías reales de los lugares.
- Revisar el contraste de las capas del mapa de MapLibre una vez elegido el estilo base.
- Medir con una herramienta automática (axe o Lighthouse) cuando existan las pantallas.

---

[Diseño](../README.md)
