# 12. Datos sincronizados y datos editados

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Los datos de las obras cambian: una serie cambia de título, se estrena otra temporada, se cancela. Pero también quiero corregir datos y añadir curiosidades a mano. Si la sincronización pisa lo que edito, lo pierdo.

## Las opciones

- Importar una vez y mantener todo a mano.
- Sincronizar todo automáticamente.
- Sincronizar los datos básicos y editar a mano los demás.

## La decisión

Sincronización automática de los datos básicos con TMDB y Wikidata, y un panel de administración para editar el resto. Cada registro importado guarda su `external_id` y su fuente. Los campos que edito a mano se marcan como bloqueados y la sincronización nunca los sobrescribe.

La sincronización llega primero. El panel de administración se añade después, pero el modelo de datos ya está preparado.

## Lo que cuesta

Es una columna más en las tablas y una regla que respetar en el código de la sincronización. Pero añadirlo después obligaría a migrar datos.

---

[Anterior](11-donde-se-despliega.md) · [Índice](README.md) · [Siguiente](13-una-sola-paleta.md)
