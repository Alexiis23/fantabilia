# Datos

**Estado:** borrador. El esquema se ha ejecutado en PostgreSQL con PostGIS con unos pocos datos de prueba.

- [`esquema.sql`](esquema.sql): las tablas, sus reglas y sus índices.
- [Fuentes](fuentes.md): de dónde sale cada dato y con qué condiciones.

## Cómo se relacionan

```mermaid
erDiagram
  ZONA ||--o{ LUGAR : agrupa
  AEROPUERTO |o--o{ ZONA : "es el más cercano a"
  OBRA ||--o{ RODAJE : tiene
  LUGAR ||--o{ RODAJE : acoge
  LUGAR ||--o| GUIA : tiene
  GUIA ||--o{ GUIA_BLOQUE : "se divide en"
  OBRA |o--o{ IMAGEN : muestra
  LUGAR |o--o{ IMAGEN : muestra
  USUARIO |o--o{ VIAJE : guarda
  USUARIO ||--o{ REFRESH_TOKEN : usa
  ZONA ||--o{ VIAJE : "es el destino de"
  OBRA |o--o{ VIAJE : inspira
  VIAJE ||--o{ PARADA : contiene
  LUGAR ||--o{ PARADA : "se visita en"
  VIAJE ||--o{ OPCION_GUARDADA : guarda
```

Las tablas con textos (zona, obra, lugar, rodaje, bloque de guía e imagen) tienen además una tabla `_traduccion`, con una fila por idioma. No salen en el diagrama para que se lea mejor.

## Las tablas principales

| Tabla | Qué guarda |
|---|---|
| `obra` | Una película o una serie |
| `lugar` | Un sitio real, con su posición y su información práctica |
| `rodaje` | Que una obra se rodó en un lugar, con el nombre en la historia y la escena |
| `zona` | Lugares que se pueden visitar en un mismo viaje |
| `guia` y `guia_bloque` | El texto de un destino, en trozos que se marcan como spoiler uno a uno |
| `imagen` | Fotos e ilustraciones, siempre con autor y licencia |
| `viaje` | Un viaje de una persona o, si no tiene usuario, uno predefinido |
| `parada` | Un lugar dentro de un viaje, con su día, su momento y su orden |
| `opcion_guardada` | El vuelo, el alojamiento o el restaurante elegido, con su enlace |

## Reglas que cuida la propia base de datos

- Un lugar es **recomendable** solo si es de acceso libre, el decorado existe y no es sensible. Se calcula solo ([decisión 14](../album/14-spoilers-y-lugares-sensibles.md)).
- Un viaje planeado o hecho siempre tiene fecha.
- Una parada tiene día y momento, o ninguno de los dos si está «Por colocar».
- Un lugar no se repite en un mismo viaje.
- Una foto no se guarda sin su origen, su autor y su licencia ([decisión 08](../album/08-contenido-con-licencia-libre.md)).
- El correo no se repite aunque cambien las mayúsculas.
- Al borrar una cuenta se borran sus viajes y sus sesiones.

El **pasaporte** no es una tabla: es una vista que se calcula con los viajes hechos.

## Lo que no se guarda

Datos de pago, la ubicación de la persona y los resultados de búsquedas de vuelos, hoteles o restaurantes que no haya elegido.

## Cambios que pide el diseño

Las pantallas elegidas enseñan datos que [`esquema.sql`](esquema.sql) todavía no guarda. Hay que decidirlos antes de crear las tablas.

| Qué enseña la pantalla | Qué hay ahora | Propuesta | Decisión |
|---|---|---|---|
| Guías por mes | `mejor_epoca` es un texto por idioma | Añadir `meses_recomendados SMALLINT[]` en `lugar` | [19](../album/19-obras-y-guias.md) |
| Una guía de Dubrovnik con varios lugares | `guia` cuelga de un solo `lugar` | Que cuelgue de `zona` | [19](../album/19-obras-y-guias.md) |
| Ilustración en tres capas y versión de noche | `imagen` no distingue capas ni versiones | Añadir la capa y la versión en `imagen` | [19](../album/19-obras-y-guias.md) |
| Título de cada día del viaje | `parada` solo guarda el número del día | Una tabla para los días, o quitar el título | [20](../album/20-viajes-y-cuenta.md) |

## Dudas abiertas

- Un viaje pertenece a una sola zona. Una ruta por Dubrovnik, Split y Šibenik necesitaría una zona «Croacia» o varias zonas por viaje.
- Los sitios turísticos que no son de rodaje llegan de OpenTripMap. Al añadirlos a un viaje hay que guardarlos como `lugar`, con su fuente.
- Los nombres de los viajes predefinidos no tienen traducción todavía.

---

[Volver a la documentación](../README.md) · [Siguiente: fuentes](fuentes.md)
