# 18. Cómo sugiere y monta la ruta el planificador

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Al elegir una serie, el planificador tiene que sugerir sus sitios más populares. Con cada elección tiene que ir montando la ruta y recomendar lo que queda cerca: más visitas, sitios para comer y alojamiento.

## Las opciones

- **Todo calculado de golpe:** cuatro preguntas y sale el viaje cerrado.
- **Todo a mano:** una lista de sitios que la persona ordena sola.
- **Paso a paso:** cada elección coloca una parada y cambia las sugerencias siguientes.

## La decisión

**Paso a paso.** La persona siempre decide; el planificador propone. Se puede probar en el [prototipo del planificador](../diseno/wireframes/prototipos/pantallas/planificador.html).

```mermaid
flowchart TD
  A["Elige la serie"] --> B["Elige la zona: Dubrovnik, Sevilla, Belfast"]
  B --> C["Días y ritmo"]
  C --> D["Sugerencias: los sitios más populares"]
  D --> E["Pulsa Añadir"]
  E --> F["Se coloca en el mejor día y orden"]
  F --> G["Se recalculan las sugerencias cercanas"]
  G -->|"añade otra"| E
  G --> H["Huecos de comida y cena: restaurantes cerca de la parada anterior"]
  G --> I["Con 2 paradas o más: alojamiento céntrico para todas"]
  H --> J["Vuelos al aeropuerto más cercano"]
  I --> J
  J --> K["Guarda el viaje"]
```

### Por qué hay que elegir zona

Una serie se rueda en varios países. Si solo se ordenara por popularidad, el mismo día podría mezclar Dubrovnik con Sevilla. La zona agrupa lugares que se pueden visitar en un mismo viaje.

### Qué significa «popular»

Al principio no hay usuarios de los que aprender, así que la popularidad es un número de 0 a 1 que se calcula en la sincronización con tres datos:

1. Número de idiomas en los que el lugar tiene artículo en Wikipedia, que da Wikidata.
2. La valoración de popularidad de OpenTripMap.
3. Una marca de «destacado» puesta a mano en el panel.

Cuando haya viajes guardados se podrá sumar cuántas veces se ha añadido cada lugar, siempre como un total y sin datos personales.

### Cómo se ordenan las sugerencias

```
puntos = 0,5 · popularidad + 0,4 · cercanía + 0,1 · variedad
```

- **Cercanía:** 1 si está al lado de una parada elegida y 0 si está fuera del radio. Sin paradas todavía, manda la popularidad.
- **Variedad:** sube lo que no se parece a lo último añadido.
- Los pesos son un punto de partida y hay que ajustarlos con viajes reales.
- Los lugares sensibles, privados o que ya no existen no se sugieren ([decisión 14](14-spoilers-y-lugares-sensibles.md)).

### Cómo se monta la ruta

1. El ritmo fija cuántas visitas caben al día: 2, 3 o 4.
2. La parada nueva va al día y a la posición donde menos metros añade. Empezar un día vacío cuenta como 1 km, para que lo cercano vaya junto en lugar de repartirse.
3. Si no cabe en ningún día, pasa a «Por colocar».
4. Añadir algo **nunca descoloca** lo que ya estaba. Reordenar todo es un botón aparte y se puede deshacer.
5. Lo que la persona mueve a mano queda fijado.

### Comida y alojamiento

- **Comer:** se busca a 500 m de la parada anterior al hueco. Si no hay nada, a 1 km y después a 2 km.
- **Dormir:** un alojamiento por zona, no por día. Se ordenan por la distancia media a todas las paradas.
- Cada sugerencia dice por qué aparece: «a 230 m de Torre Minčeta».

### Qué hace cada parte

| Paso | Front (Angular) | Back (Spring) |
|---|---|---|
| Elegir serie | `/planificador?obra=juego-de-tronos` | `GET /api/obras` |
| Elegir zona | Lista de zonas | `GET /api/obras/{obra}/zonas` |
| Sugerencias | Vuelve a pedirlas al cambiar las paradas | `GET /api/zonas/{id}/sugerencias?obra=&paradas=` |
| Colocar la parada | Se calcula aquí, al instante | |
| Comer | Pide solo los huecos visibles | `GET /api/cercanos?tipo=comer&lat=&lon=&radio=` |
| Dormir | Con 2 paradas o más | `GET /api/alojamientos?paradas=` |
| Vuelos | Al poner fechas y origen | `GET /api/vuelos?origen=&zona=&desde=&hasta=` |
| Guardar | Pide la cuenta si no la hay | `POST /api/viajes` |

En Angular, un almacén con signals guarda obra, zona, ritmo y paradas; la ruta, las distancias y los huecos son valores calculados a partir de ellas. Las peticiones esperan unos 300 ms tras el último cambio y se cancela la anterior.

Las sugerencias salen de PostGIS:

```sql
SELECT l.id,
       0.5 * l.popularidad
     + 0.4 * COALESCE(GREATEST(0, 1 - c.metros / 3000), 0) AS puntos,
       c.metros
FROM lugar l
LEFT JOIN LATERAL (
  SELECT MIN(ST_Distance(l.posicion, p.posicion)) AS metros
  FROM lugar p
  WHERE p.id = ANY(:paradas)
) c ON TRUE
WHERE l.zona_id = :zona
  AND l.recomendable
  AND l.id <> ALL(:paradas)
  AND EXISTS (SELECT 1 FROM rodaje r WHERE r.lugar_id = l.id AND r.obra_id = :obra)
ORDER BY puntos DESC
LIMIT 12;
```

`posicion` es de tipo `geography(Point, 4326)`, para que las distancias salgan en metros. La variedad se aplica después, en Java.

### Qué se añade al modelo de datos

- **Zona:** nombre, centro y aeropuerto más cercano. Cada Lugar pertenece a una.
- **Lugar:** `popularidad`, `destacado` y `recomendable`.
- **Parada:** `dia`, `momento` (mañana, comida, tarde, cena, noche), `orden` y `fijada`.
- **Opción guardada:** vuelo, alojamiento o restaurante elegido, con su enlace y si ya está reservado.
- **Aeropuerto:** código IATA y posición.

## Lo que cuesta

- Alguien tiene que definir las zonas. Se pueden proponer agrupando lugares cercanos y corregirlas en el panel.
- Las distancias son en línea recta. En una ciudad con murallas o islas, el camino real es más largo.
- Si Overpass o la API de vuelos fallan, el plan tiene que seguir funcionando y ofrecer «Reintentar».
- Hay que guardar en caché lo cercano para respetar los límites de los servicios abiertos.

---

[Anterior](17-propuestas-del-planificador.md) · [Índice](README.md) · [Siguiente](19-obras-y-guias.md)
