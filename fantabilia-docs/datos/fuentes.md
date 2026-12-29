# Fuentes de datos

Las condiciones marcadas como **consultadas** se revisaron el 29 de diciembre de 2026. Pueden cambiar: hay que volver a mirarlas antes de publicar la web.

## Lo que se importa y se guarda

| Fuente | Para qué | Condiciones | Revisión |
|---|---|---|---|
| TMDB | Títulos, sinopsis, años y géneros | Gratis si el uso no es comercial. Hay que mostrar su logotipo y el aviso «This product uses the TMDB API but is not endorsed or certified by TMDB.» | [Consultada](https://developer.themoviedb.org/docs/faq) |
| Wikidata | Localizaciones de rodaje y número de idiomas con artículo | Datos de dominio público (CC0). Hay que identificarse con un `User-Agent` propio y un contacto, o bloquea las peticiones | [Consultada](https://www.mediawiki.org/wiki/Wikidata_Query_Service/User_Manual) |
| OpenTripMap | Sitios turísticos y su popularidad | Licencia ODbL: hay que citar la fuente. Falta mirar el límite de peticiones | [Consultada en parte](https://dev.opentripmap.com) |
| Wikimedia Commons y Unsplash | Fotos de los lugares | La licencia de cada foto, que se guarda con ella | Foto a foto |

## Lo que se pregunta en el momento

| Fuente | Para qué | Condiciones | Revisión |
|---|---|---|---|
| Nominatim | Buscar direcciones | Una petición por segundo **para toda la web**, no por persona. Hay que identificarse, citar a OpenStreetMap y guardar en caché. **Prohíbe autocompletar mientras se escribe** | [Consultada](https://operations.osmfoundation.org/policies/nominatim/) |
| Teselas del mapa | Fondo del mapa en MapLibre | **Falta elegir proveedor**, entre los de [abajo](#proveedores-del-mapa). El navegador las pide directamente, así que el proveedor ve la IP de la persona | Consultada |
| Overpass | Restaurantes y alojamientos cercanos | Datos de OpenStreetMap, con cita. Falta mirar los límites | Por revisar |
| Open-Meteo | Clima | Sin clave. Menos de 10.000 peticiones al día y solo uso no comercial. Licencia CC BY 4.0, con cita | [Consultada](https://open-meteo.com/en/terms) |
| Frankfurter | Cambio de moneda | Datos del Banco Central Europeo | Por revisar |
| Aviasales Data API | Precio orientativo de vuelos | Con registro. Precios guardados entre 2 y 7 días, no en directo. Falta comprobar la cobertura | [Consultada](https://support.travelpayouts.com/hc/en-us/articles/203956083-Requirements-for-Aviasales-data-API-access) |

## Adónde se enlaza

Booking para alojamiento, y Skyscanner, Omio o Aviasales para transporte. Hay que comprobar que los enlaces admiten destino y fechas. La API de Booking queda descartada porque [pide un contrato de afiliado](https://developers.booking.com/demand/docs/getting-started/prerequisites).

## Qué hay en Wikidata

Primera revisión, el 29 de diciembre de 2026, leyendo las fichas en un buscador. No es un recuento exacto: falta repetirlo con consultas.

| Obra | Qué aparece como lugar de rodaje | ¿Sirve? |
|---|---|---|
| [Juego de Tronos](https://www.wikidata.org/wiki/Q23572) | Diez países o territorios: Croacia, España, Islandia… | No. Ningún sitio concreto |
| [La Comunidad del Anillo](https://www.wikidata.org/wiki/Q127367) | Hobbiton, Glenorchy, Skippers Canyon, Mount Owen y otros | Sí, unos nueve |
| [Harry Potter y la piedra filosofal](https://www.wikidata.org/wiki/Q102438) | Alnwick, catedral de Gloucester, Leadenhall Market, Christ Church y otros | Sí, unos siete |
| [Harry Potter y la cámara secreta](https://www.wikidata.org/wiki/Q102244) | Londres, dos condados y la catedral de Gloucester | Casi nada |
| [The Witcher](https://www.wikidata.org/wiki/Q47500433) | Castillos y museos de Hungría y Eslovaquia | A medias. No aparece Ogrodzieniec |
| [Los últimos Jedi](https://www.wikidata.org/wiki/Q18486021) | Dubrovnik, Skellig Michael, dos salares y un estudio | Sí, pero Dubrovnik es la ciudad entera |

En general, solo un [7,42 % de las películas](https://www.wikidata.org/wiki/Wikidata:WikiProject_Movies/Numbers) tiene algún lugar de rodaje. El nombre dentro de la historia casi nunca está, y la escena no se ha visto en ninguna.

**Para qué sirve entonces:** para los datos del lugar (coordenadas, nombre en español e inglés, número de idiomas). La unión entre la obra, el lugar y su papel se escribe a mano y se comprueba en otra fuente.

## Proveedores del mapa

| Proveedor | Precio | A favor | En contra |
|---|---|---|---|
| [OpenFreeMap](https://openfreemap.org) | Gratis, sin límites ni registro, también para uso comercial | Sin clave ni cookies. Funciona con MapLibre | Sin garantía de servicio: puede cambiar o cerrar |
| [Protomaps](https://protomaps.com) | Gratis; se paga solo guardar el archivo | El mapa es un archivo propio, recortado a las zonas del proyecto. No depende de nadie | Hay que alojarlo y actualizarlo |
| [MapTiler](https://www.maptiler.com/cloud/pricing/) | Gratis sin uso comercial, con límite mensual | Editor de estilos | Clave, logotipo y se para al llegar al límite |
| [Stadia Maps](https://stadiamaps.com/pricing/) | Gratis sin uso comercial, 200.000 créditos al mes | Estilos propios en todos los planes | Con cuenta y límite |

**Google Maps no se puede copiar a mano:** sus [condiciones](https://www.google.com/intl/en-GB/help/terms_maps/) prohíben copiar el contenido. Tampoco hace falta, porque OpenStreetMap permite redibujarlo si se cita.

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
