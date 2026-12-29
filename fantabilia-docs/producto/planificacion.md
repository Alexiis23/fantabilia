# Planificación

**Estado:** en marcha. Entrega prevista: hacia el **27 de enero de 2027**. Ritmo: unas 4 horas al día.

| Semana | Fechas | Al terminar se puede… | Horas |
|---|---|---|---|
| 1 | 30 dic a 5 ene | Recorrer el catálogo con datos reales, en internet | 32 |
| 2 | 6 a 12 ene | Entrar y montar un viaje | 33 |
| 3 | 13 a 19 ene | Usar la web entera, de la serie al pasaporte | 36 |
| 4 | 20 a 26 ene | Presentar el proyecto | 33 |
| | | **Total** | **134** |

**Las cuentas van justas.** Cuatro horas al día durante 28 días son 112, sin descansar ninguno. Faltan unas 22, que salen con 3 horas más cada día de fin de semana. Las horas son una estimación: se corrigen al acabar cada semana.

## Semana 1: 30 dic a 5 ene

| Trabajo | Horas |
|---|---|
| Proyecto creado y página vacía desplegada, con base de datos y cookies | 8 |
| Base de datos con Flyway y primeros datos cargados con archivos | 8 |
| Obras, ficha, guías y guía de un destino | 16 |

## Semana 2: 6 a 12 ene

| Trabajo | Horas |
|---|---|
| Cuenta: registrarse, entrar, recuperar la contraseña y cookies | 12 |
| Planificador: empezar, añadir, mover, deshacer y sugerencias | 16 |
| Escribir y comprobar los primeros rodajes | 5 |

## Semana 3: 13 a 19 ene

| Trabajo | Horas |
|---|---|
| Terminar el planificador y guardar el viaje | 4 |
| Inicio con el estilo nuevo, con una lista de destinos en lugar del globo | 4 |
| Mapa real con paradas | 6 |
| Viajes predefinidos, guardados, calendario, pasaporte y perfil | 12 |
| Restaurantes y alojamientos cercanos | 4 |
| Enlace para buscar vuelos | 1 |
| Resto de rodajes y textos en inglés | 5 |

## Semana 4: 20 a 26 ene

| Trabajo | Horas |
|---|---|
| Pruebas y arreglos | 6 |
| Memoria y presentación | 8 |
| Páginas legales y 404 | 3 |
| Panel: editar lugares y rodajes | 6 |
| Entrar con Google | 4 |
| Globo de la portada, encima de la lista | 6 |

Los estados de carga y error, el modo sin spoilers y la accesibilidad van dentro de cada pantalla, no al final.

## Qué versión se hace primero

No se quita nada, pero estas partes empiezan por su versión pequeña y crecen si sobra tiempo:

| Parte | Versión pequeña | Lo que se añade después |
|---|---|---|
| Panel | Editar lugares y rodajes. Lo demás se carga con archivos | Las otras secciones |
| Vuelos | Enlace a un buscador con el destino | Precio orientativo |
| Sincronización | Una carga inicial desde TMDB y Wikidata | Repetirla de forma automática |
| Globo | Gira y se pulsa un destino | Ventanas y viajes pendientes |

## Cuándo parar y mirar

- **5 de enero:** si la web no está desplegada, se arregla antes de seguir.
- **12 de enero:** si no se puede añadir y mover una parada, el globo y Google esperan.
- **19 de enero:** desde aquí no se empieza nada nuevo que no esté en la semana 4.
- **24 de enero:** último día para el globo y Google. Si no están, se entrega sin ellos y la web funciona igual.

## Riesgos

| Riesgo | Qué se hace |
|---|---|
| Wikidata tiene pocos lugares de rodaje | La [primera revisión](../datos/fuentes.md#qué-hay-en-wikidata) lo confirma: los rodajes se escriben a mano, 40 o 60 en total |
| El despliegue con SSR, Docker y cookies da problemas | Desplegar una página vacía en la semana 1, no al final |
| Un servicio gratuito cambia o cierra | Está detrás de una interfaz y se puede cambiar ([decisión 04](../album/04-monolito-modular-hexagonal.md)) |
| El planificador se alarga | Hacer primero añadir, mover y guardar; las sugerencias por cercanía después |

---

[Anterior: requisitos](requisitos.md) · [Producto](README.md)
