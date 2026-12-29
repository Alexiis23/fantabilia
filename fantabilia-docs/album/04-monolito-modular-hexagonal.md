# 04. Un monolito modular con enfoque hexagonal

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

El back-end puede ser una sola aplicación o varias que se comunican entre sí. Aparte, el código por dentro puede organizarse en capas clásicas o con un dominio central y adaptadores. Son dos preguntas distintas.

## Las opciones

- Microservicios.
- Monolito con capas clásicas.
- Monolito modular con enfoque hexagonal.

## La decisión

Un monolito modular con enfoque hexagonal. Los módulos son catálogo, usuarios, viajes y administración. Las APIs externas (TMDB, mapas, lugares cercanos, clima) quedan detrás de interfaces, de modo que se pueden cambiar de proveedor sin tocar el núcleo.

Los microservicios resuelven problemas de equipos grandes y de escalado independiente. Con una persona y dos meses, solo sumarían complejidad: varios despliegues, comunicación entre servicios y fallos distribuidos.

## Lo que cuesta

El enfoque hexagonal añade interfaces y archivos que, en un proyecto tan pequeño, podrían parecer excesivos. Lo compensa poder cambiar de proveedor de datos y probar el núcleo sin conexión.

---

[Anterior](03-las-herramientas.md) · [Índice](README.md) · [Siguiente](05-renderizado-en-servidor.md)
