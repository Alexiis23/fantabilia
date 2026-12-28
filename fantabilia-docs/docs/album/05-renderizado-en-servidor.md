# 05. Renderizado en servidor

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Una web de guías de viaje vive del buscador. Una aplicación Angular normal se ejecuta en el navegador, así que Google recibe una página casi vacía y las vistas previas al compartir enlaces salen sin título ni imagen.

## Las opciones

- Renderizado solo en el navegador.
- Prerenderizado: el HTML se genera una vez al compilar.
- Renderizado en servidor (SSR): el HTML se genera en cada petición.

## La decisión

Renderizado en servidor sobre Node. Las páginas públicas llevan el contenido ya generado. Las URL incluyen el idioma (`/es`, `/en`).

Las razones técnicas, de más a menos peso para este proyecto:

1. **El contenido está en la primera respuesta.** Google ejecuta JavaScript, pero en una segunda fase y con retraso. Los rastreadores de WhatsApp, Facebook, X o LinkedIn no lo ejecutan, así que sin SSR las vistas previas salen sin título ni imagen.
2. **Metadatos distintos por página.** Cada guía necesita su propio `<title>`, descripción, URL canónica, etiquetas `hreflang` y datos estructurados JSON-LD (lugares turísticos de schema.org). Todo eso tiene que venir ya escrito en el HTML.
3. **Códigos HTTP reales.** En una app solo de navegador, una guía inexistente devuelve un 200 con una pantalla de error (un «soft 404»). Con SSR el servidor responde un 404 de verdad y puede hacer redirecciones 301, por ejemplo al cambiar el idioma o el nombre de una obra.
4. **Carga inicial más rápida.** Sin SSR el navegador descarga el JavaScript, lo ejecuta, pide los datos a la API y solo entonces pinta. Con SSR el usuario ve la guía antes de que termine de cargar el JavaScript. Ayuda sobre todo en móviles modestos, donde un viajero consulta la web.
5. **Menos peticiones duplicadas.** Los datos que el servidor ya pidió a la API viajan en el propio HTML (`TransferState`) y la hidratación reutiliza el DOM existente en lugar de repintarlo.
6. **Una sola puerta hacia el back.** El servidor Node puede reenviar `/api` hacia Spring, de modo que front y API comparten origen. Eso simplifica la cookie del JWT, `SameSite` y CORS. Se puede conseguir también con reglas de reescritura de Vercel, así que esta razón no es exclusiva de SSR.

**Por qué SSR y no solo prerenderizado.** El prerenderizado cumpliría los puntos 1 a 3. Pero Fantabilia tendrá muchas páginas (obras, lugares y guías, por dos idiomas) y su contenido se sincroniza con TMDB y Wikidata y se edita desde el panel de administración. Con SSR no hay que recompilar toda la web para publicar un cambio.

**Un factor práctico.** Node es el entorno con el que me siento más cómodo, y eso reduce el riesgo de no terminar a tiempo. No es la razón principal, pero cuenta.

## Lo que cuesta

- Hace falta un servidor Node en marcha, con arranques lentos si se despliega sin servidor.
- El tiempo hasta la primera respuesta es algo mayor que con una página estática.
- `window`, `localStorage` y el globo 3D no pueden ejecutarse en el servidor: se cargan solo en el navegador.
- Hay que comprobar todo esto desplegado en Vercel, junto con el back en Docker (está en la lista de la [memoria](../memoria.md)).

---

[Anterior](04-monolito-modular-hexagonal.md) · [Índice](README.md) · [Siguiente](06-obras-lugares-y-rodajes.md)
