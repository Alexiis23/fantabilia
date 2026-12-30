
# Fantabilia

Una web de viajes temáticos para quien se enamora de un lugar viendo una serie o una película. Descubre dónde se rodaron Juego de Tronos, El Señor de los Anillos, Harry Potter o The Witcher, y planifica el viaje completo: guías, curiosidades, alojamiento, restaurantes y rutas.

> **Estado:** el diseño está cerrado y el código acaba de empezar. El front, el back y la base de datos ya arrancan, pero la web todavía no tiene páginas propias.

## Qué hace

- **Guías de rodaje.** Para cada obra, sus escenas (por ejemplo «Callejón Diagon» o «El Muro»), enlazadas con el lugar real donde se grabaron.
- **Modo sin spoilers.** Para ver los lugares sin destripar la trama.
- **Globo terráqueo interactivo** (solo en escritorio), con ventanas emergentes de los sitios y de tus viajes pendientes.
- **Viajes predefinidos y sugerencias**, que cada persona puede modificar.
- **Calendario de viajes** y **pasaporte de lugares visitados**. Los viajes tienen tres estados: deseado, planeado y hecho.
- **Información práctica de cada sitio:** horarios, precio, accesibilidad, mejor época, si es de acceso restringido o propiedad privada, y si el decorado ya no existe.
- **Alojamiento, restaurantes y puntos de interés cerca**, con enlaces para reservar fuera de la web.
- **Español e inglés.**

## Para quién

Para la persona que se inspira en una serie y después quiere convertirlo en un viaje completo, no solo saber «qué rodaje me pilla cerca».

## Principios

1. **Solo contenido con licencia libre.** Fotos de Wikimedia Commons o Unsplash y tipografías de Google Fonts, siempre con su atribución guardada.
2. **Lugares peligrosos o privados no se recomiendan** como destino de viaje, pero se dice que se rodó allí. Cada guía incluye avisos de respeto y sostenibilidad.
3. **Sin reseñas, fotos ni comentarios de usuarios.** No hay contenido que moderar.
4. **Se guarda lo mínimo.** El RGPD y el consentimiento de cookies son obligatorios desde el primer día.
5. **En móvil, menos es más.** La web no satura al usuario con todo lo que mostraría en un ordenador.
6. **Accesibilidad AA.** Todos los textos cumplen el contraste mínimo de WCAG AA.

## En qué punto está

| Bloque | Al terminarlo, la persona puede… | Estado |
|---|---|---|
| Diseño | Ver cómo será la web: decisiones, modelo de datos, wireframes y UI Kit | Hecho |
| Base | Abrir la web y recorrer sus pantallas | En marcha |
| A. Catálogo | Explorar obras, escenas, localizaciones y guías | Pendiente |
| B. Servidor y datos | Ver contenido real que viene de una base de datos | En marcha |
| C. Cuenta y viajes | Guardar viajes, ver su calendario y su pasaporte | Pendiente |
| D. Mapa y globo | Ubicar los sitios y ver lo que hay cerca | Pendiente |
| E. Administración | Editar datos desde un panel, con sincronización automática | Pendiente |
| F. Estilo y pulido | Usar la web con su diseño definitivo | Pendiente |

## Cómo arrancarla

Hace falta tener instalados **Docker**, **Java 25** y **Node 24.15 o posterior**. Maven no: viene con el proyecto. Los comandos son para PowerShell y parten de la raíz del repositorio.

1. La base de datos, con Docker Desktop abierto:

   ```powershell
   docker compose up -d
   ```

2. El back, en una terminal. La primera vez, Flyway crea las tablas y carga el [catálogo inicial](fantabilia-docs/datos/catalogo/README.md):

   ```powershell
   cd fantabilia-proyecto\back
   .\mvnw.cmd spring-boot:run
   ```

3. El front, en otra terminal:

   ```powershell
   cd fantabilia-proyecto\front
   npm install
   npm start
   ```

| Qué | Dirección |
|---|---|
| Web | http://localhost:4200 |
| Estado del back | http://localhost:8080/actuator/health |
| Consola de la base de datos (Adminer) | http://localhost:8081 |

En Adminer, el motor es PostgreSQL, el servidor es `bd`, y el usuario, la contraseña y la base de datos son `fantabilia`. Solo valen en local.

Para borrar la base de datos local y empezar de cero: `docker compose down -v`.

## Tecnología

| Parte | Con qué | Estado |
|---|---|---|
| Front | Angular 22 (componentes standalone, signals y RxJS donde haga falta) con renderizado en servidor (SSR) sobre Node | En marcha |
| Estilos | Tailwind CSS | En marcha |
| Back | Java con Spring Boot y API REST, como monolito modular con enfoque hexagonal | En marcha |
| Base de datos | PostgreSQL con PostGIS, con Flyway | En marcha |
| Seguridad | JWT en cookie HttpOnly con refresh token, CORS con credenciales y reCAPTCHA | Previsto |
| Datos de obras | TMDB (títulos y sinopsis) y Wikidata (localizaciones de rodaje) | Previsto |
| Mapas | MapLibre con OpenStreetMap y Nominatim | Previsto |
| Lugares cercanos | OpenTripMap y Overpass (restaurantes y puntos de interés) | Previsto |
| Clima y cambio | Open-Meteo y Frankfurter | Previsto |
| Imágenes | Cloudinary, con licencia y autoría guardadas en la base de datos | Previsto |
| Despliegue | Front en Vercel; back en Docker; PostgreSQL gestionado (Neon o Supabase) | Previsto |

## El estilo

Paleta **Ciruela y oro**: un morado profundo con dorado, sobre un fondo crema cálido. Tipografías Fraunces para los títulos e Inter para el texto, ambas gratuitas. La paleta está pensada para cumplir el contraste AA en todos los textos.

| Color | Código | Para qué |
|---|---|---|
| Ciruela | `#4E2A72` | Botones, enlaces y cabecera |
| Oro | `#D9A441` | Acento: llamadas a la acción y marcadores. Nunca como texto sobre crema |
| Crema | `#FBF6EE` | Fondo |
| Tinta | `#2A1B33` | Texto |
| Vino | `#8B3A5A` | Detalles y etiquetas |

## Documentación

Está en [`fantabilia-docs`](fantabilia-docs/README.md):

- [Memoria](fantabilia-docs/memoria.md): el proyecto contado de principio a fin.
- [Álbum](fantabilia-docs/album/README.md): una página por cada decisión importante.
- [Cambios realizados](fantabilia-docs/cambios.md): qué ha cambiado de idea por el camino.
- [Producto](fantabilia-docs/producto/README.md): [mapa de sitio](fantabilia-docs/producto/mapa-de-sitio.md), requisitos y planificación.
- [Diseño](fantabilia-docs/diseno/README.md): UI Kit, [pantallas elegidas](fantabilia-docs/diseno/wireframes/pantallas.md) y prototipos que se pueden probar.
- [Datos](fantabilia-docs/datos/README.md): modelo, esquema de la base de datos y fuentes.
- [Arquitectura](fantabilia-docs/arquitectura/README.md): estructura, seguridad y despliegue.
- [API](fantabilia-docs/api/README.md): cómo hablan el front y el back.
- [Pruebas](fantabilia-docs/pruebas/README.md): plan de pruebas.
- [Referencias](fantabilia-docs/referencias.md).

## Autor

Erick Alexis Guerrero Espiritusanto. Trabajo de fin de grado. Desarrollo de Aplicaciones Web.
