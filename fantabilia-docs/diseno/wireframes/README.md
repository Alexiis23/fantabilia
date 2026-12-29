# Wireframes y pantallas

Capturas de las pantallas diseñadas hasta ahora y prototipos que se pueden probar. Las decisiones están en las páginas [15](../../album/15-pantalla-de-inicio.md), [16](../../album/16-mapa-de-sitio-y-recorrido.md), [17](../../album/17-propuestas-del-planificador.md) y [18](../../album/18-como-sugiere-la-ruta.md) del álbum.

## Cómo probar los prototipos

Abre en el navegador cualquier archivo `.html` de la carpeta [`prototipos`](prototipos). No hay que instalar nada. Si añades `?wireframe=1` al final de la dirección, se ve en blanco y negro.

- Los precios, restaurantes y hoteles son **de ejemplo**, y las posiciones del mapa son aproximadas.
- Las distancias son en línea recta.
- Nada se guarda al cerrar la página.
- `prototipo.js` es un motor mínimo solo para enseñar el diseño. No es código de la web, que se hará en Angular.
- Las fuentes son Fraunces e Inter, con licencia SIL Open Font License, incluida en `prototipos/fuentes`.

El mapa de sitio y el recorrido del viaje están en [producto](../../producto/mapa-de-sitio.md).

## Inicio

![Inicio en escritorio](img/color/inicio-escritorio.png)

Las versiones de móvil y tablet están en [Figma](https://www.figma.com/design/lnaqyD5VlCjUx1KYVi0cvH). El menú de esta captura hay que actualizarlo con el de la página 16.

## Planificador

### 0. Columnas

Los días en columnas y el buscador al lado. Se arrastran las paradas de un día a otro. [Abrir el prototipo](prototipos/0-columnas.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/0-columnas-escritorio.png" width="480" alt="0. Columnas, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/0-columnas-movil.png" width="160" alt="0. Columnas, móvil en blanco y negro"> |
| Color | <img src="img/color/0-columnas-escritorio.png" width="480" alt="0. Columnas, escritorio en color"> | <img src="img/color/0-columnas-movil.png" width="160" alt="0. Columnas, móvil en color"> |

Con un vuelo y un alojamiento elegidos, y las vistas Buscar y Mapa en móvil:

<img src="img/color/0-columnas-vuelos-escritorio.png" width="480" alt="Planificador con la pestaña de vuelos abierta"> <img src="img/color/0-columnas-buscar-movil.png" width="160" alt="Vista Buscar en móvil"> <img src="img/color/0-columnas-mapa-movil.png" width="160" alt="Vista Mapa en móvil">

### 1. El mapa manda

Se pulsa un punto del mapa y se añade a un día. [Abrir el prototipo](prototipos/1-mapa.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/1-mapa-escritorio.png" width="480" alt="1. El mapa manda, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/1-mapa-movil.png" width="160" alt="1. El mapa manda, móvil en blanco y negro"> |
| Color | <img src="img/color/1-mapa-escritorio.png" width="480" alt="1. El mapa manda, escritorio en color"> | <img src="img/color/1-mapa-movil.png" width="160" alt="1. El mapa manda, móvil en color"> |

### 2. Un día, momento a momento

Mañana, comida, tarde, cena y noche. Cada hueco trae ideas cercanas. [Abrir el prototipo](prototipos/2-dia-a-dia.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/2-dia-a-dia-escritorio.png" width="480" alt="2. Un día, momento a momento, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/2-dia-a-dia-movil.png" width="160" alt="2. Un día, momento a momento, móvil en blanco y negro"> |
| Color | <img src="img/color/2-dia-a-dia-escritorio.png" width="480" alt="2. Un día, momento a momento, escritorio en color"> | <img src="img/color/2-dia-a-dia-movil.png" width="160" alt="2. Un día, momento a momento, móvil en color"> |

### 3. Preguntas y te lo monto

Cuatro preguntas y sale un borrador del viaje. [Abrir el prototipo](prototipos/3-preguntas.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/3-preguntas-escritorio.png" width="480" alt="3. Preguntas y te lo monto, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/3-preguntas-movil.png" width="160" alt="3. Preguntas y te lo monto, móvil en blanco y negro"> |
| Color | <img src="img/color/3-preguntas-escritorio.png" width="480" alt="3. Preguntas y te lo monto, escritorio en color"> | <img src="img/color/3-preguntas-movil.png" width="160" alt="3. Preguntas y te lo monto, móvil en color"> |

El borrador que sale después de las cuatro preguntas:

<img src="img/color/3-preguntas-resultado-escritorio.png" width="480" alt="Borrador del viaje repartido en tres días">

### 4. Tu viaje es una temporada

Los días son episodios y las paradas, escenas ilustradas. [Abrir el prototipo](prototipos/4-temporada.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/4-temporada-escritorio.png" width="480" alt="4. Tu viaje es una temporada, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/4-temporada-movil.png" width="160" alt="4. Tu viaje es una temporada, móvil en blanco y negro"> |
| Color | <img src="img/color/4-temporada-escritorio.png" width="480" alt="4. Tu viaje es una temporada, escritorio en color"> | <img src="img/color/4-temporada-movil.png" width="160" alt="4. Tu viaje es una temporada, móvil en color"> |

### 5. Todo de un vistazo

Una tabla con los siete días. Se arrastra y se rellenan los huecos. [Abrir el prototipo](prototipos/5-semana.html)

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/5-semana-escritorio.png" width="480" alt="5. Todo de un vistazo, escritorio en blanco y negro"> | <img src="img/blanco-y-negro/5-semana-movil.png" width="160" alt="5. Todo de un vistazo, móvil en blanco y negro"> |
| Color | <img src="img/color/5-semana-escritorio.png" width="480" alt="5. Todo de un vistazo, escritorio en color"> | <img src="img/color/5-semana-movil.png" width="160" alt="5. Todo de un vistazo, móvil en color"> |

## Recorrido completo

Une las preguntas de la 3, los momentos del día de la 2 y el mapa de la 1. Se elige la serie, la zona y el ritmo; salen los sitios más populares y, con cada parada, se monta la ruta y cambian las sugerencias. [Abrir el prototipo](prototipos/6-recorrido.html)

Incluye Juego de Tronos (Dubrovnik y Sevilla) y Harry Potter (Londres y Oxford). La lógica está explicada en la [página 18](../../album/18-como-sugiere-la-ruta.md).

### Elegir la serie

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/6-recorrido-serie-escritorio.png" width="480" alt="Elegir la serie, escritorio"> | <img src="img/blanco-y-negro/6-recorrido-serie-movil.png" width="160" alt="Elegir la serie, móvil"> |
| Color | <img src="img/color/6-recorrido-serie-escritorio.png" width="480" alt="Elegir la serie, escritorio"> | <img src="img/color/6-recorrido-serie-movil.png" width="160" alt="Elegir la serie, móvil"> |

### Primeras sugerencias

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/6-recorrido-sugerencias-escritorio.png" width="480" alt="Primeras sugerencias, escritorio"> | <img src="img/blanco-y-negro/6-recorrido-sugerencias-movil.png" width="160" alt="Primeras sugerencias, móvil"> |
| Color | <img src="img/color/6-recorrido-sugerencias-escritorio.png" width="480" alt="Primeras sugerencias, escritorio"> | <img src="img/color/6-recorrido-sugerencias-movil.png" width="160" alt="Primeras sugerencias, móvil"> |

### Ruta en marcha

| | Escritorio | Móvil |
|---|---|---|
| Blanco y negro | <img src="img/blanco-y-negro/6-recorrido-ruta-escritorio.png" width="480" alt="Ruta en marcha, escritorio"> | <img src="img/blanco-y-negro/6-recorrido-ruta-movil.png" width="160" alt="Ruta en marcha, móvil"> |
| Color | <img src="img/color/6-recorrido-ruta-escritorio.png" width="480" alt="Ruta en marcha, escritorio"> | <img src="img/color/6-recorrido-ruta-movil.png" width="160" alt="Ruta en marcha, móvil"> |

---

[Diseño](../README.md)
