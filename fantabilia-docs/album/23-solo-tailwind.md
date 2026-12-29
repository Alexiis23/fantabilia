# 23. Solo Tailwind

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

La [decisión 03](03-las-herramientas.md) usaba Bootstrap para maquetar y Tailwind para personalizar. Con las pantallas ya dibujadas, el diseño es a medida: portadas en capas, mapa, frase que se completa. Quedaba poco que aprovechar de Bootstrap.

## Las opciones

- Seguir con los dos.
- Solo Bootstrap, cambiando sus estilos.
- Solo Tailwind.

## La decisión

**Solo Tailwind.** Hay una única forma de escribir estilos, los colores y medidas del [UI Kit](../diseno/ui-kit/README.md) se definen en un solo sitio y no hay que evitar choques entre dos librerías.

Los puntos de corte no cambian: 576, 768, 992 y 1200 px. Ahora se definen en Tailwind.

## Lo que cuesta

- Bootstrap traía hechos los diálogos, los menús y los avisos. Hay que construirlos, con `<dialog>` del navegador o con Angular CDK, y cuidar el foco y el teclado.
- Las plantillas llevan muchas clases. Lo que se repita se convierte en un componente de Angular.

---

[Anterior](22-el-planificador-y-su-mapa.md) · [Índice](README.md) · [Siguiente](24-trece-tablas.md)
