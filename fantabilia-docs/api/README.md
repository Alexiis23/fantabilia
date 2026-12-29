# API

**Estado:** borrador. Cuando exista el código, la referencia será la que genere OpenAPI y este documento se quedará con las normas.

## Normas

- Todo cuelga de `/api` y va en JSON.
- El idioma se pide con la cabecera `Accept-Language`. Si falta una traducción, se devuelve el español ([decisión 07](../album/07-espanol-e-ingles.md)).
- La sesión viaja en una cookie. Los cambios llevan además la cabecera `X-XSRF-TOKEN`.
- Las listas largas se piden por páginas: `?pagina=0&tamano=20`.
- Las fechas van como `2027-05-14` y las distancias, en metros.
- La API marca qué es spoiler; el front lo oculta.

## Catálogo · público

| Método y ruta | Qué devuelve |
|---|---|
| `GET /api/obras?tipo=&buscar=` | Lista de obras |
| `GET /api/obras/{obra}` | Ficha con sus lugares de rodaje |
| `GET /api/obras/{obra}/zonas` | Zonas donde se rodó, con cuántos lugares hay en cada una |
| `GET /api/guias?obra=&zona=` | Lista de destinos con guía |
| `GET /api/guias/{lugar}` | Guía con sus bloques, rodajes, imágenes e información práctica |
| `GET /api/viajes-predefinidos` | Lista de viajes de ejemplo |
| `GET /api/viajes-predefinidos/{viaje}` | Un viaje de ejemplo con sus paradas |

## Planificador · público

| Método y ruta | Qué devuelve |
|---|---|
| `GET /api/zonas/{id}/sugerencias?obra=&paradas=&incluir=rodajes,turismo` | Lugares ordenados por popularidad y cercanía |
| `GET /api/cercanos?tipo=comer&lat=&lon=&radio=` | Restaurantes cerca de un punto |
| `GET /api/alojamientos?paradas=&tipo=` | Alojamientos ordenados por distancia media a las paradas |
| `GET /api/vuelos?origen=&zona=&desde=&hasta=` | Precio mínimo y máximo orientativo, y de qué día es el dato |
| `GET /api/clima?zona=&fecha=` | Previsión, o el tiempo habitual si falta mucho |
| `GET /api/cambio?de=EUR&a=GBP` | Tipo de cambio |

Ejemplo de sugerencia:

```json
{
  "id": 42,
  "nombre": "Torre Minčeta",
  "nombreFiccion": "Qarth",
  "posicion": { "lat": 42.6426, "lon": 18.1078 },
  "popularidad": 0.8,
  "motivo": { "tipo": "cercania", "metros": 140, "de": "Puerta de Pile" }
}
```

## Cuenta

| Método y ruta | Qué hace | Quién |
|---|---|---|
| `POST /api/auth/registro` | Crea la cuenta | Todos |
| `POST /api/auth/entrar` | Abre la sesión | Todos |
| `POST /api/auth/google` | Abre la sesión con Google | Todos |
| `POST /api/auth/renovar` | Renueva la sesión | Con cookie de renovación |
| `POST /api/auth/salir` | Cierra la sesión | Usuario |
| `GET /api/yo` · `PATCH /api/yo` | Ver y cambiar el perfil | Usuario |
| `GET /api/yo/datos` | Descarga todos sus datos | Usuario |
| `DELETE /api/yo` | Borra la cuenta y sus viajes | Usuario |

## Mis viajes · usuario

| Método y ruta | Qué hace |
|---|---|
| `GET /api/viajes?estado=` | Sus viajes |
| `POST /api/viajes` | Guarda el borrador entero |
| `GET /api/viajes/{id}` | Un viaje con paradas y opciones |
| `PUT /api/viajes/{id}` | Guarda todos los cambios de una vez |
| `DELETE /api/viajes/{id}` | Lo borra |
| `GET /api/pasaporte` | Lugares visitados |

El planificador guarda el viaje **entero** con `PUT`, no parada a parada. Es más simple y evita que quede a medias. Pedir un viaje de otra persona devuelve 404, para no confirmar que existe.

## Panel · administrador

| Método y ruta | Qué hace |
|---|---|
| `POST`, `PUT` y `DELETE` en `/api/admin/obras`, `/lugares`, `/rodajes`, `/guias`, `/zonas` y `/imagenes` | Edita el catálogo y bloquea los campos cambiados |
| `POST /api/admin/sincronizacion` | Lanza la sincronización |
| `GET /api/admin/pendientes` | Rodajes sin escena y textos sin traducir. El [panel](../album/21-panel-legales-y-404.md) pide también los lugares sin horario |

## Errores

Se usa el formato estándar *Problem Details* (RFC 9457), que Spring incluye:

```json
{
  "title": "Faltan datos",
  "status": 400,
  "detail": "Un viaje planeado necesita fecha de inicio.",
  "campos": { "fechaInicio": "Elige una fecha" }
}
```

| Código | Cuándo |
|---|---|
| 400 | Falta algo o no es válido |
| 401 | No hay sesión |
| 403 | Hay sesión, pero no permiso |
| 404 | No existe |
| 409 | Choca con algo que ya existe, como un correo registrado |
| 429 | Demasiadas peticiones |
| 503 | Un servicio externo no responde y no hay nada guardado |

---

[Volver a la documentación](../README.md)
