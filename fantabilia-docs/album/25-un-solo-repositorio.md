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
├── front/             Angular
├── back/              Spring Boot
└── fantabilia-docs/   esta documentación
```

| Herramienta | Para qué |
|---|---|
| Maven | Compilar, probar y arrancar el back |
| Flyway | Guardar cada cambio de la base de datos en un archivo numerado, para que sea igual en todas partes |
| Transloco | Los textos de la interfaz en español e inglés |

Las versiones exactas se apuntan aquí al crear el proyecto.

## Lo que cuesta

- Vercel y el servicio del back tienen que saber qué carpeta les toca a cada uno.
- Un cambio en la documentación no debería volver a desplegar la web. Hay que configurarlo.
- Un archivo de Flyway que ya se ha ejecutado no se edita: se escribe otro.

---

[Anterior](24-trece-tablas.md) · [Índice](README.md)
