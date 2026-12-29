# 07. Español e inglés desde el principio

**Fecha:** 28 dic 2026 · **Estado:** Vigente, salvo cómo se guarda el contenido, que cambia en la [24](24-trece-tablas.md)

## El problema

La web tiene que ser multilingüe, y añadir idiomas más tarde duele: afecta al esquema de la base de datos, a las URL y a los textos de la interfaz.

## Las opciones

- Solo español, y traducir después.
- Traducir solo la interfaz.
- Tres capas: interfaz, mensajes de la API y contenido.

## La decisión

Español e inglés desde el principio, en tres capas:

- **Interfaz:** los textos viven en Angular, uno por idioma.
- **Mensajes de la API:** se resuelven en Spring con `MessageSource` y la cabecera `Accept-Language`.
- **Contenido:** guías, escenas, curiosidades y descripciones se guardan en tablas de traducción por entidad, con una fila por idioma. TMDB aporta títulos y sinopsis traducidos.

## Lo que cuesta

Todo el contenido propio hay que escribirlo dos veces. Si falta una traducción, la web muestra el español.

---

[Anterior](06-obras-lugares-y-rodajes.md) · [Índice](README.md) · [Siguiente](08-contenido-con-licencia-libre.md)
