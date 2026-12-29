# 19. Obras y guías

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

Faltaban cuatro páginas: obras, ficha de una obra, guías y guía de un destino. Tenían que seguir la paleta Ciruela y oro, las ilustraciones propias y el modo sin spoilers.

## Las opciones

| | A. El reparto | B. La postal | C. El camino |
|---|---|---|---|
| Idea | Los lugares son los actores: «Dubrovnik hace de Desembarco del Rey» | Por delante la escena, por detrás el sitio real | Cada obra es una ruta con paradas |
| Punto fuerte | Se entiende al leerlo | Une las guías con el pasaporte | Une las guías con el planificador |
| Lo que cuesta | Pide buenos textos | Depende mucho de las ilustraciones | Pide coordenadas y meses en cada destino |

Las tres están en [propuestas](../diseno/wireframes/propuestas.md#obras-y-guías-primera-ronda).

## La decisión

Una **segunda ronda**, porque las tres primeras se veían planas. Se conservan «Dubrovnik hace de…» y la cartelera de la A, y las guías por mes de la C. El estilo pasa a ser el de una **revista de viajes**: ilustraciones por capas que se mueven, título detrás del paisaje y una imagen que se arrastra para comparar la historia y la vida real.

El resultado está en [pantallas elegidas](../diseno/wireframes/pantallas.md#obras-y-guías) y marca el estilo de todas las demás páginas.

Se miraron Netflix Voyage en France y Route 66 Centennial (Awwwards), Spots Travel, Good Roads y Kronborg Castle (Siteinspire) y Nothing to Watch (recent.design).

## Lo que cuesta

- Cada obra necesita su ilustración en tres capas, y cada lugar, una versión de día y otra de noche.
- El cambio de portada dura hasta 700 ms. Es una excepción a los 150 a 250 ms del [UI Kit](../diseno/ui-kit/README.md#7-medidas-y-movimiento) y se apaga con `prefers-reduced-motion`.
- Pide [cambios en los datos](../datos/README.md#cambios-que-pide-el-diseño): los meses recomendados, las capas de imagen y de qué cuelga una guía.
- Los meses y las condiciones de visita que se ven son orientativos.

---

[Anterior](18-como-sugiere-la-ruta.md) · [Índice](README.md) · [Siguiente](20-viajes-y-cuenta.md)
