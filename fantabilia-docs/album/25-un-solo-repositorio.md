# 25. Un solo repositorio y sus herramientas

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

Antes de crear el proyecto hay que decidir dónde vive el código y con qué se construye. Cambiarlo después obliga a mover todo.

## Las opciones

- Dos repositorios, uno para el front y otro para el back.
- Uno solo, con una carpeta para cada parte.

## La decisión

**Un solo repositorio**, con la documentación al lado del código:

```
fantabilia/
├── docker-compose.yml     base de datos local
├── fantabilia-proyecto/
│   ├── front/             Angular
│   └── back/              Spring Boot
└── fantabilia-docs/       esta documentación
```

| Herramienta | Para qué |
|---|---|
| Maven | Compilar, probar y arrancar el back |
| Flyway | Guardar cada cambio de la base de datos en un archivo numerado, para que sea igual en todas partes |
| Transloco | Los textos de la interfaz en español e inglés |

Versiones al crear el proyecto, el 30 de diciembre de 2026:

| Parte | Versión |
|---|---|
| Front | Angular 22.3, TypeScript 6.0, Tailwind 4 y Vitest 5, con Node 24 |
| Back | Spring Boot 4.2.1 con Java 25. Maven 3.10.2 viene incluido en el proyecto |
| Base de datos local | PostgreSQL 17 con PostGIS 3.5, en Docker |

Transloco se añade con las primeras pantallas.

**En local se usa PostgreSQL y no H2.** H2 no tiene PostGIS ni trata igual las columnas `JSONB`, así que habría que mantener un segundo esquema.

## Lo que cuesta

- Vercel y el servicio del back tienen que saber qué carpeta les toca a cada uno.
- Un cambio en la documentación no debería volver a desplegar la web. Hay que configurarlo.
- Un archivo de Flyway que ya se ha ejecutado no se edita: se escribe otro.

---

[Anterior](24-trece-tablas.md) · [Índice](README.md) · [Siguiente](26-donde-van-los-estilos.md)
