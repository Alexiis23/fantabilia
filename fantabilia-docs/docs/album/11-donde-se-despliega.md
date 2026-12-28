# 11. Dónde se despliega

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

Quería desplegar con Vercel y Docker. Pero Vercel no ejecuta aplicaciones Java ni contenedores: está pensado para front-end y funciones sin servidor.

## Las opciones

- Todo en un VPS.
- Front en Vercel y back en otro servicio.

## La decisión

- **Front Angular con SSR:** Vercel.
- **Back Spring Boot:** en un contenedor Docker, en un servicio como Render, Railway o Fly.io, o en un VPS pequeño. Falta elegir cuál.
- **PostgreSQL con PostGIS:** gestionado, en Neon o Supabase, ambos con PostGIS.

## Lo que cuesta

Son tres servicios, no uno. Los planes gratuitos suelen «dormir» el back si no tiene tráfico, y habrá que decidirlo antes del despliegue. Además, la cookie del JWT obliga a que front y back compartan dominio o subdominio.

---

[Anterior](10-sesion-jwt-y-recaptcha.md) · [Índice](README.md) · [Siguiente](12-datos-sincronizados-y-editados.md)
