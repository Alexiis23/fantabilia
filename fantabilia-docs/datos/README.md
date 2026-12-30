# Datos

**Estado:** borrador. Son 13 tablas. El esquema se ha ejecutado en PostgreSQL 16 con PostGIS, con datos inventados.

- [`esquema.sql`](esquema.sql): las tablas, sus reglas y sus índices.
- [Fuentes](fuentes.md): de dónde sale cada dato y con qué condiciones.
- [Catálogo inicial](catalogo/README.md): las primeras películas, series, lugares y rodajes, y lo que les falta.

## Cómo se relacionan

```mermaid
erDiagram
  ZONA ||--o{ LUGAR : agrupa
  ZONA ||--o| GUIA : tiene
  GUIA ||--o{ GUIA_BLOQUE : "se divide en"
  LUGAR |o--o{ GUIA_BLOQUE : "se cuenta en"
  OBRA ||--o{ RODAJE : tiene
  LUGAR ||--o{ RODAJE : acoge
  OBRA |o--o{ IMAGEN : muestra
  LUGAR |o--o{ IMAGEN : muestra
  ZONA |o--o{ IMAGEN : muestra
  USUARIO |o--o{ VIAJE : guarda
  USUARIO ||--o{ TOKEN : usa
  ZONA ||--o{ VIAJE : "es el destino de"
  OBRA |o--o{ VIAJE : inspira
  VIAJE ||--o{ VIAJE_DIA : "se reparte en"
  VIAJE ||--o{ PARADA : contiene
  VIAJE_DIA |o--o{ PARADA : ordena
  LUGAR ||--o{ PARADA : "se visita en"
  VIAJE ||--o{ OPCION_GUARDADA : guarda
```

Con todos sus campos:

![Las 13 tablas con sus campos y sus relaciones](img/esquema.png)

Morado, el catálogo; ocre, los viajes; vino, la cuenta. En dorado, los campos con textos en dos idiomas. La flecha pequeña marca un enlace a otra tabla.

## Los textos en dos idiomas

Van en una columna `textos` de tipo `JSONB`, dentro de cada tabla ([decisión 24](../album/24-trece-tablas.md)):

```json
{ "es": { "nombre": "Torre Minčeta" }, "en": { "nombre": "Minčeta Tower" } }
```

- El español es obligatorio en el nombre o título. Si falta el inglés, la función `texto()` devuelve el español.
- La base no detecta una errata en el nombre de un campo. Lo comprueba el back al guardar.
- Los nombres de los viajes de cada persona no se traducen. Los predefinidos usan `nombre_en` y `titulo_en`.

## Las tablas

| Tabla | Qué guarda |
|---|---|
| `obra` | Una película o una serie |
| `lugar` | Un sitio real, con su posición y su información práctica |
| `rodaje` | Que una obra se rodó en un lugar, con el nombre en la historia, la escena, de dónde sale el dato y si está revisado |
| `zona` | Un destino: lugares que se visitan en un mismo viaje, sus meses recomendados y su aeropuerto |
| `guia` y `guia_bloque` | El texto de un destino, en trozos que se marcan como spoiler uno a uno |
| `imagen` | Fotos e ilustraciones, siempre con autor y licencia. De día o de noche, enteras o en tres capas |
| `viaje` | Un viaje de una persona o, si no tiene usuario, uno predefinido |
| `viaje_dia` | Cada día de un viaje, con un título opcional |
| `parada` | Un lugar dentro de un viaje, con su día, su momento y su orden |
| `opcion_guardada` | El vuelo, el alojamiento o el restaurante elegido, con su enlace |
| `usuario` | La cuenta y sus preferencias |
| `token` | Sesiones abiertas y enlaces para cambiar la contraseña |

## Reglas que cuida la propia base de datos

- Un lugar es **recomendable** solo si es de acceso libre, el decorado existe y no es sensible. Se calcula solo ([decisión 14](../album/14-spoilers-y-lugares-sensibles.md)).
- Un viaje planeado o hecho siempre tiene fecha.
- Una parada tiene día y momento, o ninguno de los dos si está «Por colocar».
- Una parada no puede ir a un día que no existe, ni se puede borrar un día con paradas.
- Un lugar no se repite en un mismo viaje.
- Cada zona tiene, como mucho, una guía.
- Un rodaje no se marca como revisado sin su nombre en la historia. La web solo enseña los revisados.
- Una foto no se guarda sin su origen, su autor y su licencia ([decisión 08](../album/08-contenido-con-licencia-libre.md)).
- El correo no se repite aunque cambien las mayúsculas.
- Al borrar una cuenta se borran sus viajes y sus sesiones.

El **pasaporte** no es una tabla: es una vista que se calcula con los viajes hechos.

## Lo que no se guarda

Datos de pago, la ubicación de la persona y los resultados de búsquedas de vuelos, hoteles o restaurantes que no haya elegido.

## Cambios que pide el diseño

Las pantallas elegidas enseñan datos que [`esquema.sql`](esquema.sql) no guardaba al principio. **Ya están incorporados.**

| Qué enseña la pantalla | Qué había | Cómo se guarda ahora | Decisión |
|---|---|---|---|
| Guías por mes | `mejor_epoca` es un texto por idioma | `zona.meses_recomendados`, con números del 1 al 12 | [19](../album/19-obras-y-guias.md) |
| Una guía de Dubrovnik con varios lugares | `guia` cuelga de un solo `lugar` | `guia` cuelga de `zona`, y cada bloque puede apuntar a un lugar | [19](../album/19-obras-y-guias.md) |
| Ilustración en tres capas y versión de noche | `imagen` no distingue capas ni versiones | `imagen.capa` e `imagen.version` | [19](../album/19-obras-y-guias.md) |
| Título de cada día del viaje | `parada` solo guarda el número del día | La tabla `viaje_dia` | [20](../album/20-viajes-y-cuenta.md) |

## Dudas abiertas

- Un viaje pertenece a una sola zona. Una ruta por Dubrovnik, Split y Šibenik necesitaría una zona «Croacia» o varias zonas por viaje.
- Los sitios turísticos que no son de rodaje llegan de OpenTripMap. Al añadirlos a un viaje hay que guardarlos como `lugar`, con su fuente.

---

[Volver a la documentación](../README.md) · [Siguiente: fuentes](fuentes.md)
