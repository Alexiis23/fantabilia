# 26. Dónde van los estilos

**Fecha:** 31 dic 2026 · **Estado:** Vigente

## El problema

La [decisión 23](23-solo-tailwind.md) dice con qué se escriben los estilos, pero no dónde se guardan. Antes de hacer las páginas hay que tener clara la estructura, los colores y los elementos que se van a compartir. Si no, cada página acabaría con su propia versión de un botón o de un color.

## Las opciones

- Todos los estilos en una sola carpeta.
- Cada página con todo lo suyo, sin nada en común.
- Lo común en un sitio y lo particular junto a cada página.

## La decisión

**Lo común en un sitio y lo particular en la carpeta de su página.** Se hace en dos momentos:

1. **Ahora, la base.** Los colores, la letra, las medidas y las piezas que se comparten.
2. **Durante el desarrollo, lo particular.** Si una página tiene un elemento o un CSS propio, se guarda en su misma carpeta. Así no se amontona todo en un solo sitio y es fácil de encontrar.

| Qué | Dónde |
|---|---|
| Colores, letra y medidas | `src/styles/` |
| Piezas que usa más de una sección | `src/app/shared/` |
| Lo que solo usa una página | La carpeta de esa página |

Por ejemplo, la portada en capas de Obras (los nombres son orientativos):

```
src/app/
├── shared/boton/          lo usan todas las páginas
└── obras/
    ├── obras.ts
    ├── obras.html
    └── portada/           solo la usa Obras
        ├── portada.ts
        ├── portada.html
        └── portada.css    solo si no basta con las clases de Tailwind
```

Si más adelante otra sección necesita esa pieza, se mueve a `shared`. Los estilos particulares también usan los colores y medidas comunes, nunca valores escritos a mano.

Las reglas del día a día están en el [README del front](../../fantabilia-proyecto/front/README.md#estilos).

## Lo que cuesta

- Hay que darse cuenta de cuándo una pieza se repite y moverla a `shared`, en lugar de copiarla.
- Al mover una pieza hay que corregir las importaciones de quien la usaba.

---

[Anterior](25-un-solo-repositorio.md) · [Índice](README.md)
