# 05. Renderizado en servidor

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Una web de guías de viaje vive del buscador. Una aplicación Angular normal se ejecuta en el navegador, así que Google recibe una página casi vacía y las vistas previas al compartir enlaces salen sin título ni imagen.

## Las opciones

- Renderizado solo en el navegador.
- Prerenderizado: el HTML se genera una vez al compilar.
- Renderizado en servidor (SSR): el HTML se genera en cada petición.

## La decisión

Renderizado en servidor sobre Node, que es el entorno con el que me siento más cómodo. Las páginas públicas llevan el contenido ya generado. Las URL incluyen el idioma (`/es`, `/en`) con etiquetas `hreflang` para el SEO.

## Lo que cuesta

Hace falta un servidor Node en marcha. Y `window`, `localStorage` y el globo 3D no pueden ejecutarse en el servidor: se cargan solo en el navegador. Hay que comprobarlo desplegado en Vercel.

---

[Anterior](04-monolito-modular-hexagonal.md) · [Índice](README.md) · [Siguiente](06-obras-escenas-y-localizaciones.md)
