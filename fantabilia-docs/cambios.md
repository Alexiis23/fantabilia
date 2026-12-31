# Cambios realizados

Qué ha cambiado de idea a lo largo del proyecto, de lo más nuevo a lo más antiguo. Aquí va el resumen; el porqué completo está en el [álbum](album/README.md).

| Fecha | Qué cambia | Antes | Ahora | Por qué | Decisión |
|---|---|---|---|---|---|
| 31 dic 2026 | Carpeta de lo que se repite en el front | `compartido` | `shared`, y lo particular de cada página, en su carpeta | Que cada estilo sea fácil de encontrar | [26](album/26-donde-van-los-estilos.md) |
| 30 dic 2026 | Carpetas del código | `front` y `back` en la raíz del repositorio | Dentro de `fantabilia-proyecto` | Separa el código de la documentación | [25](album/25-un-solo-repositorio.md) |
| 30 dic 2026 | Primeros datos | Importarlos de Wikidata y completarlos | Escritos a mano, casi todos con su fuente, y [cargados desde un archivo](datos/catalogo/README.md) | Wikidata casi no tiene lugares concretos ni los nombres de la historia | — |
| 29 dic 2026 | Planificación | Ocho semanas, sin fechas | Cuatro semanas, del 30 de diciembre al 27 de enero | La entrega es hacia el 27 de enero | [Planificación](producto/planificacion.md) |
| 29 dic 2026 | Base de datos | 19 tablas, que con el diseño nuevo pasaban a 22, con una de traducción por entidad | **13 tablas**, con los dos idiomas en una columna `JSONB` | Menos código y consultas más cortas para una sola persona | [24](album/24-trece-tablas.md) |
| 29 dic 2026 | Guías | Una por lugar | Una por destino | La guía de Dubrovnik reúne varios lugares | [24](album/24-trece-tablas.md) |
| 29 dic 2026 | Estilos | Bootstrap para maquetar y Tailwind para personalizar | **Solo Tailwind** | El diseño es a medida y dos librerías se estorban | [23](album/23-solo-tailwind.md) |
| 29 dic 2026 | Mapa del planificador | Puntos sobre un fondo, a un lado | Mapa real a todo el ancho, de día y de noche | No ayudaba a orientarse | [22](album/22-el-planificador-y-su-mapa.md) |
| 29 dic 2026 | Planificador | Seis propuestas sin decidir | Una pantalla que une partes de todas | Había que cerrar la pantalla central | [22](album/22-el-planificador-y-su-mapa.md) |
| 29 dic 2026 | Estilo de las pantallas | Primera ronda, más plana | Revista de viajes, con ilustraciones por capas | No convencían ni el estilo ni la composición | [19](album/19-obras-y-guias.md) |
| 28 dic 2026 | Vuelos, alojamiento y comida | Enlaces sueltos a otras webs | Se busca y se filtra dentro, y se compra fuera | Evitar saltar entre muchas webs | [16](album/16-mapa-de-sitio-y-recorrido.md) |
| 28 dic 2026 | Imágenes de la portada | Fotografías | Ilustraciones propias | Siguen la paleta del proyecto | [15](album/15-pantalla-de-inicio.md) |
| 28 dic 2026 | Colores | Una paleta por serie | Una sola: Ciruela y oro | Más serio y más fácil de mantener | [13](album/13-una-sola-paleta.md) |
| 28 dic 2026 | Modelo de datos | Escenas y lugares ficticios como tablas propias | Un solo enlace: el rodaje | Las fuentes externas no dan esos datos | [06](album/06-obras-lugares-y-rodajes.md) |

## Cómo se apunta un cambio

1. Se escribe una página nueva en el álbum y se marca la antigua. La antigua no se borra: cuenta lo que se pensaba entonces.
2. Se añade una fila arriba de esta tabla.
3. Se corrigen los documentos que cuentan cómo son las cosas ahora.

---

[Volver a la documentación](README.md)
