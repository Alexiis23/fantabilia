# 09. APIs gratuitas

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

La web necesita mapas, ubicaciones, lugares cercanos, clima y cambio de moneda, y debe mantenerse gratuita. Airbnb, además, no tiene API pública.

## Las opciones

- Google Maps y Google Places: mejor calidad, pero de pago y con licencia que prohíbe guardar sus datos.
- Mapbox.
- MapLibre con OpenStreetMap y servicios abiertos.

## La decisión

Un conjunto gratuito:

| Necesidad | Servicio |
|---|---|
| Mapas | MapLibre con OpenStreetMap |
| Buscar direcciones | Nominatim, con caché (límite de una petición por segundo) |
| Puntos de interés | OpenTripMap |
| Restaurantes y alojamientos cercanos | Overpass API (OpenStreetMap) |
| Clima | Open-Meteo |
| Tipo de cambio | Frankfurter (datos del BCE) |
| Alojamiento | Enlaces a Booking con afiliación, sin reservar dentro de la web |
| Vuelos y transporte | Enlaces profundos (Skyscanner, Omio) |

Las consultas a lugares cercanos se hacen en vivo desde el back, con una caché de corta duración para no saturar los servicios.

## Lo que cuesta

La calidad de los datos de OpenStreetMap varía según el lugar. Y los servicios abiertos tienen límites de uso, que hay que comprobar con tráfico real. Está en la lista de la [memoria](../memoria.md).

---

[Anterior](08-contenido-con-licencia-libre.md) · [Índice](README.md) · [Siguiente](10-sesion-jwt-y-recaptcha.md)
