# 24. Trece tablas en lugar de veintidós

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

El diseño pedía guardar más cosas: meses recomendados, guías por destino, capas de imagen y días con título. Con eso, el esquema llegaba a 22 tablas, y 7 de ellas solo guardaban textos en español e inglés ([decisión 07](07-espanol-e-ingles.md)). Es mucho para una sola persona.

## Las opciones

| | 22 tablas | 13 tablas |
|---|---|---|
| Textos en dos idiomas | Una tabla de traducción por entidad | Una columna `JSONB` en cada tabla |
| A favor | Más normalizada. La base controla cada texto | Menos código. Una ficha se lee de una vez, con sus dos idiomas |
| En contra | Más clases, uniones y formularios | Hay que aprender a usar JSON en Spring y validarlo en el back |
| Uniones para sacar los lugares de una zona con su papel y su obra | 8 | 2 |
| Trabajo extra estimado | De 15 a 25 horas | De 5 a 8 horas |

También se pensó en MongoDB. Se descarta porque obras y lugares se relacionan muchos a muchos y habría que repetir datos.

## La decisión

**Trece tablas**, en PostgreSQL con PostGIS:

- Los textos van en una columna `textos`, con el español obligatorio.
- El aeropuerto pasa a ser un dato de `zona`.
- Las sesiones y la recuperación de contraseña comparten la tabla `token`.
- La guía cuelga de `zona` y no de `lugar`, así que Dubrovnik tiene una sola guía. Cambia lo que decía la [decisión 06](06-obras-lugares-y-rodajes.md).

El resto de tablas mantiene sus claves y sus reglas. El detalle está en [datos](../datos/README.md).

## Lo que cuesta

- Los textos no están normalizados. Se acepta porque siempre se leen junto a su fila y solo hay dos idiomas.
- Una errata en el nombre de un campo del JSON no la detecta la base. La valida el back.
- Buscar por nombre necesita un índice especial, que ya está en el esquema. Solo cubre el español.
- Volver a las tablas de traducción con la web a medias costaría uno o dos días.

---

[Anterior](23-solo-tailwind.md) · [Índice](README.md) · [Siguiente](25-un-solo-repositorio.md)
