# Arquitectura

**Estado:** borrador. Los proyectos están creados, pero los módulos de esta página aún no están escritos. El código está en `fantabilia-proyecto`.

- [Seguridad y privacidad](seguridad.md)
- [Despliegue](despliegue.md)

## Vista general

```mermaid
flowchart LR
  P["Navegador"] --> F["Front: Angular 22 con SSR (Node)"]
  F -->|"/api"| B["Back: Spring Boot"]
  B --> D[("PostgreSQL con PostGIS")]
  B --> C["Caché de búsquedas"]
  B --> E["TMDB, Wikidata, OpenTripMap, Overpass, Nominatim, Open-Meteo, Frankfurter, vuelos"]
  P --> M["Teselas del mapa"]
  P --> I["Imágenes: Cloudinary"]
```

El navegador **nunca llama directamente** a las APIs de datos. Pasa siempre por el back, que guarda las claves, respeta los límites y usa la caché.

## Back: un monolito por módulos

La razón está en la [decisión 04](../album/04-monolito-modular-hexagonal.md).

| Módulo | De qué se ocupa |
|---|---|
| `catalogo` | Obras, lugares, rodajes, guías, zonas e imágenes |
| `usuarios` | Registro, sesión, perfil y borrado de la cuenta |
| `viajes` | Viajes, paradas, opciones guardadas, calendario y pasaporte |
| `cercanos` | Restaurantes, alojamientos, clima, cambio y vuelos |
| `administracion` | Edición del catálogo y sincronización |

La decisión 04 nombra cuatro módulos. `cercanos` se separa porque es el único que depende de servicios externos en cada petición.

Cada módulo se organiza igual:

```
viajes/
├── dominio/          reglas, sin Spring ni base de datos
├── aplicacion/       casos de uso
│   └── puertos/      lo que necesita del exterior, como interfaces
└── infraestructura/
    ├── web/          controladores REST
    ├── persistencia/ base de datos
    └── externo/      clientes de APIs
```

La regla es una sola: **el dominio no conoce la infraestructura**. Por ejemplo, `BuscadorDeRestaurantes` es un puerto y `OverpassAdapter` lo cumple. Para cambiar de proveedor se escribe otro adaptador.

## Front

```
src/app/
├── nucleo/       sesión, idioma, interceptores y errores
├── compartido/   componentes, pipes y directivas que se repiten
├── obras/  guias/  viajes/  planificador/  mis-viajes/  cuenta/  panel/
```

- Componentes standalone y rutas que se cargan cuando hacen falta.
- El estado va en signals. RxJS solo para las peticiones y para esperar mientras se escribe.
- **Pipes:** `distancia` (230 m, 1,2 km) y `fechaCorta`, que cambian con el idioma.
- **Directivas:** `faSpoiler`, que oculta un texto hasta que se revela.
- Lo que usa `window`, el globo y el mapa se cargan solo en el navegador ([decisión 05](../album/05-renderizado-en-servidor.md)).

### El planificador por dentro

```mermaid
sequenceDiagram
  actor P as Persona
  participant A as Planificador (Angular)
  participant B as Back
  participant D as PostGIS
  participant O as Overpass
  P->>A: Añadir «Torre Minčeta»
  A->>A: Coloca la parada en el mejor día
  A->>B: Sugerencias con las paradas nuevas
  B->>D: Lugares por popularidad y cercanía
  D-->>A: Lista ordenada
  A->>B: Restaurantes cerca del hueco
  alt está en caché
    B-->>A: Lista guardada
  else
    B->>O: Busca a 500 m
    O-->>B: Restaurantes
    B-->>A: Lista ordenada
  end
```

La persona ve su parada colocada al instante; las sugerencias llegan después. Las reglas están en la [decisión 18](../album/18-como-sugiere-la-ruta.md).

## Caché

Valores de partida, por ajustar con uso real:

| Qué | Cuánto se guarda |
|---|---|
| Restaurantes y alojamientos de una zona | 24 horas |
| Direcciones de Nominatim | 30 días |
| Clima | 1 hora |
| Cambio de moneda | 24 horas |
| Precio de vuelos | 6 horas |

## Cuando algo falla

- Cada servicio externo tiene un tiempo máximo de espera, por ejemplo 5 segundos.
- Si falla, se enseña lo último guardado, aunque sea antiguo. Si no hay nada, un aviso con «Reintentar».
- El resto de la página sigue funcionando.

---

[Volver a la documentación](../README.md) · [Siguiente: seguridad](seguridad.md)
