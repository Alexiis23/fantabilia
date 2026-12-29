# 16. Mapa de sitio y recorrido del viaje

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Planificar un viaje obliga a saltar entre muchas webs. Fantabilia tiene que condensar en un mismo sitio la búsqueda de vuelos, alojamiento, comida y visitas, para que la persona solo salga cuando va a comprar.

## Las opciones

- Enlaces sueltos a cada plataforma, sin filtrar nada antes.
- Buscar y filtrar dentro, y salir solo para comprar.
- Vender o simular el pago dentro.

## La decisión

**Buscar y filtrar dentro, comprar fuera.** Los pagos, reales o simulados, se descartan: complican demasiado el proyecto para el tiempo disponible y no son su objetivo.

```mermaid
flowchart TD
  I["Inicio /"] --> O["Obras /obras"]
  I --> G["Guías /guias"]
  I --> V["Viajes predefinidos /viajes"]
  I --> P["Planificador /planificador"]
  I --> M["Mis viajes (con cuenta) /mis-viajes"]
  O --> O1["Ficha de la obra /obras/:obra"]
  G --> G1["Guía de un destino /guias/:lugar"]
  V --> V1["Viaje de ejemplo /viajes/:viaje"]
  M --> M1["Guardados"]
  M --> M2["Calendario"]
  M --> M3["Pasaporte"]
```

![Mapa de sitio](../producto/img/mapa-de-sitio.png)

El detalle de cada página está en [producto](../producto/mapa-de-sitio.md). Todas las rutas llevan delante `/es` o `/en`. Fuera del menú quedan entrar o registrarse, el perfil, el panel de administración y las páginas legales.

- **Obras** es el catálogo de películas y series. Cada ficha enlaza a sus guías y viajes.
- **Guías** es la lista de destinos con guía, con filtros y sin mapa, porque el globo del inicio ya cumple esa función.
- **Vuelos** con precio orientativo y **alojamiento** sin precio, con enlace a la web donde se reserva.
- La cuenta se pide solo al guardar.

## Lo que cuesta

- Fantabilia no sabe si la compra se completó: la persona lo marca a mano.
- No se sabe si un alojamiento tiene plazas: OpenStreetMap solo dice qué sitios existen.
- Para los precios de vuelos se propone la API de datos de Aviasales, que da precios guardados de 2 a 7 días. Falta comprobar que tenga datos de las rutas que interesan. La [decisión 09](09-apis-gratuitas.md) solo preveía enlaces.

---

[Anterior](15-pantalla-de-inicio.md) · [Índice](README.md) · [Siguiente](17-propuestas-del-planificador.md)
