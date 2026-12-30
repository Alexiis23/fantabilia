# Memoria del proyecto

Última actualización: 30 de diciembre de 2026. Fase actual: código, con el proyecto recién creado.

## De dónde sale

La idea parte de un lugar concreto: Dubrovnik. Muchas personas llegan a Croacia por Juego de Tronos, pero no hay un sitio que les diga qué escena se rodó dónde, cómo llegar y qué más ver cerca. Lo mismo pasa con Nueva Zelanda y El Señor de los Anillos, o con Escocia y Harry Potter.

De ahí sale [la idea](album/01-la-idea.md): una web de viajes temáticos que convierta las ganas de visitar un paisaje visto en pantalla en un viaje completo, con guías, curiosidades, alojamiento, restaurantes y rutas.

## Cómo se usa

Se abre la web y se elige una serie o una película. Cada obra está enlazada con los lugares reales donde se rodó, y cada enlace indica la escena que se grabó allí, por ejemplo «Callejón Diagon» o «El Muro». Desde ahí se ve la guía del sitio, sus curiosidades y la información práctica: horarios, precio, accesibilidad y mejor época.

En ordenador, un globo terráqueo interactivo muestra los destinos y los viajes pendientes. En móvil no hay globo: se navega con listas, más sencillas y menos recargadas.

Los viajes pasan por tres estados: deseado, planeado y hecho. Los planeados salen en el calendario y los hechos pasan al pasaporte de lugares visitados. La web trae viajes predefinidos y sugerencias, y cada persona puede modificar los suyos.

## Cómo ha ido cambiando

**Un único estilo en lugar de uno por serie.** La primera idea era cambiar los colores según la película elegida. Al pensarlo me pareció poco serio y difícil de mantener, así que ahora hay [una sola paleta](album/13-una-sola-paleta.md) y la identidad de cada serie vendrá de sus fotos y su contenido.

**Un modelo de datos más simple.** Una localización real aparece en varias producciones: Nueva Zelanda en El Señor de los Anillos y en El Hobbit, Dubrovnik en Juego de Tronos y en Star Wars. Por eso obras y lugares se relacionan muchos a muchos. El primer planteamiento, con escenas y lugares ficticios como entidades propias, resultaba demasiado complejo para el tiempo disponible y las fuentes externas no aportan esos datos. Ahora un único enlace, el [rodaje](album/06-obras-lugares-y-rodajes.md), guarda la escena y el nombre dentro de la historia. Más tarde, el esquema se quedó en [13 tablas](album/24-trece-tablas.md), con los dos idiomas en la misma fila.

**Del alojamiento dentro de la web a los enlaces.** Airbnb no tiene API pública, así que la web enlaza a las plataformas de reserva en lugar de reservar por su cuenta. Está recogido en [las APIs gratuitas](album/09-apis-gratuitas.md).

**Del enlace suelto a buscar dentro.** La web no vende ni cobra, pero tampoco se limita a poner enlaces: vuelos, alojamiento, comida y visitas se buscan y se filtran en Fantabilia, y solo se sale para comprar. Está en [el mapa de sitio y recorrido](album/16-mapa-de-sitio-y-recorrido.md).

**El planificador, en el centro.** Empezó siendo un paso más y ahora es la pantalla principal. Se dibujaron [seis propuestas](album/17-propuestas-del-planificador.md) y un recorrido completo en el que [cada elección monta la ruta y cambia las sugerencias](album/18-como-sugiere-la-ruta.md). La versión definitiva une partes de todas, con [un mapa propio](album/22-el-planificador-y-su-mapa.md) que cambia de día a noche cuando se pasa de la vida real a la historia.

**De fotografías a ilustraciones en la portada.** [La pantalla de inicio](album/15-pantalla-de-inicio.md) usa ilustraciones propias con la paleta del proyecto. Las guías siguen usando fotos con licencia libre.

**De pantallas correctas a una revista de viajes.** Las tres primeras propuestas para obras y guías funcionaban, pero se veían planas. La segunda ronda cambió el rumbo: ilustraciones por capas, títulos enormes detrás del paisaje y una imagen que se arrastra para pasar de la historia a la vida real. Ese estilo se aplicó después a [viajes y cuenta](album/20-viajes-y-cuenta.md) y al [panel, las legales y el 404](album/21-panel-legales-y-404.md). El camino está en la [página 19](album/19-obras-y-guias.md).

**De «un back-end en Java» a un monolito hexagonal.** Con una sola persona y tan poco tiempo, los microservicios serían complejidad sin beneficio. La decisión está en [el monolito modular](album/04-monolito-modular-hexagonal.md).

**Ideas que se quedan fuera por ahora.** Reseñas, fotos de usuarios y comentarios, videojuegos, anime y libros, analítica y el modo oscuro. Alguna volverá si hay tiempo.

## Normas que no se tocan

1. **Solo contenido con licencia libre.** Las imágenes y las tipografías se guardan con su autoría y su licencia.
2. **Los lugares peligrosos o privados no se recomiendan** para viajar, pero se dice que se rodó allí.
3. **Se puede evitar el spoiler.** Hay un modo sin spoilers.
4. **Se guarda lo mínimo.** El RGPD y el consentimiento de cookies se cumplen desde el primer día.
5. **Los datos que edito a mano no se pisan.** La sincronización automática nunca sobrescribe lo que he corregido.
6. **Los textos cumplen el contraste AA.**
7. **Las claves no se suben al repositorio.**

## Alcance

El proyecto lo desarrollo una sola persona, como trabajo de fin de grado. Por eso hay un orden de prioridades: primero el catálogo de obras, lugares y rodajes con sus guías; después las cuentas y los viajes; y al final el globo, el panel de administración y los detalles de estilo.

La monetización queda fuera. Se presenta como modelo de negocio teórico: enlaces de afiliación a plataformas de reserva y de actividades. Más detalle en [las decisiones sobre alcance](album/02-usuario-y-alcance.md).

## Lo que falta por comprobar

- La calidad y cobertura de las localizaciones de rodaje en Wikidata. Hay que ver cuántas obras tienen datos suficientes.
- Los límites de uso de Nominatim, OpenTripMap y Overpass con tráfico real.
- La web con renderizado en servidor desplegada en Vercel, junto con el back en Docker.
- El globo 3D con SSR, que solo puede cargarse en el navegador.
- El contraste y la accesibilidad con teclado y lector de pantalla, cuando haya código.
- La paleta con fotografías reales: hasta ahora solo se ha probado con marcadores de posición.

## Uso de IA

He usado un asistente de IA para contrastar opciones, comprobar contrastes de color, dibujar las pantallas de prueba, programar los prototipos y ayudar a redactar esta documentación. Las ideas y las decisiones que recoge el álbum son mías.

## El estilo

La paleta se llama **Ciruela y oro**: un morado profundo con dorado sobre fondo crema. Está explicada en [la página 13 del álbum](album/13-una-sola-paleta.md).

## Siguiente paso

Con todas las páginas dibujadas, empieza el código, con una [planificación](producto/planificacion.md) de cuatro semanas. Queda revisar los borradores de [datos](datos/README.md), [arquitectura](arquitectura/README.md) y [API](api/README.md). Después, el bloque «Base»: abrir la web y recorrer sus pantallas.

---

[Volver a la documentación](README.md)
