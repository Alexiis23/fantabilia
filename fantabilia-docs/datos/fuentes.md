# Fuentes de datos

Las condiciones marcadas como **consultadas** se revisaron el 29 de diciembre de 2026. Pueden cambiar: hay que volver a mirarlas antes de publicar la web.

## Lo que se importa y se guarda

| Fuente | Para qué | Condiciones | Revisión |
|---|---|---|---|
| TMDB | Títulos, sinopsis, años y géneros | Gratis si el uso no es comercial. Hay que mostrar su logotipo y el aviso «This product uses the TMDB API but is not endorsed or certified by TMDB.» | [Consultada](https://developer.themoviedb.org/docs/faq) |
| Wikidata | Localizaciones de rodaje y número de idiomas con artículo | Datos de dominio público (CC0) | Por revisar |
| OpenTripMap | Sitios turísticos y su popularidad | Licencia ODbL: hay que citar la fuente. Falta mirar el límite de peticiones | [Consultada en parte](https://dev.opentripmap.com) |
| Wikimedia Commons y Unsplash | Fotos de los lugares | La licencia de cada foto, que se guarda con ella | Foto a foto |

## Lo que se pregunta en el momento

| Fuente | Para qué | Condiciones | Revisión |
|---|---|---|---|
| Nominatim | Buscar direcciones | Una petición por segundo **para toda la web**, no por persona. Hay que identificarse, citar a OpenStreetMap y guardar en caché. **Prohíbe autocompletar mientras se escribe** | [Consultada](https://operations.osmfoundation.org/policies/nominatim/) |
| Teselas del mapa | Fondo del mapa en MapLibre | **Falta elegir proveedor.** Tiene que dar teselas vectoriales, permitir estilo propio y citar a OpenStreetMap. El navegador las pide directamente, así que el proveedor ve la IP de la persona | Por revisar |
| Overpass | Restaurantes y alojamientos cercanos | Datos de OpenStreetMap, con cita. Falta mirar los límites | Por revisar |
| Open-Meteo | Clima | Sin clave. Menos de 10.000 peticiones al día y solo uso no comercial. Licencia CC BY 4.0, con cita | [Consultada](https://open-meteo.com/en/terms) |
| Frankfurter | Cambio de moneda | Datos del Banco Central Europeo | Por revisar |
| Aviasales Data API | Precio orientativo de vuelos | Con registro. Precios guardados entre 2 y 7 días, no en directo. Falta comprobar la cobertura | [Consultada](https://support.travelpayouts.com/hc/en-us/articles/203956083-Requirements-for-Aviasales-data-API-access) |

## Adónde se enlaza

Booking para alojamiento, y Skyscanner, Omio o Aviasales para transporte. Hay que comprobar que los enlaces admiten destino y fechas. La API de Booking queda descartada porque [pide un contrato de afiliado](https://developers.booking.com/demand/docs/getting-started/prerequisites).

## Un aviso sobre los enlaces de afiliación

TMDB y Open-Meteo son gratis **solo si el uso no es comercial**. Mientras Fantabilia sea un trabajo de clase con enlaces normales, encaja. Si algún día los enlaces dan comisión, el proyecto podría contar como comercial y habría que pedir permiso o pagar. Por eso la [decisión 02](../album/02-usuario-y-alcance.md) deja la monetización como modelo teórico.

## Cómo se sincroniza

1. Una tarea programada pide los cambios a TMDB y Wikidata.
2. Busca cada registro por su fuente y su `external_id`. Si no existe, lo crea.
3. Actualiza los campos, salvo los que están en `campos_bloqueados`.
4. Los rodajes nuevos entran sin escena y quedan pendientes de completar en el panel.
5. Si algo falla, se registra y se sigue con el siguiente.

---

[Anterior: modelo de datos](README.md) · [Volver a la documentación](../README.md)
