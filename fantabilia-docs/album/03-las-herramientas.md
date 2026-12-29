# 03. Las herramientas

**Fecha:** 28 dic 2026 · **Estado:** Vigente, salvo los estilos, que cambian en la [23](23-solo-tailwind.md)

## El problema

Hay que elegir con qué se construye cada parte, sabiendo que lo hará una sola persona y que debe poder terminarse.

## Las opciones

- **Front:** Angular con componentes standalone y signals; o NgModules con RxJS en todo.
- **Estilos:** solo Bootstrap, solo Tailwind, o los dos.
- **Back:** Java con Spring Boot, o Node.
- **Base de datos:** PostgreSQL con PostGIS, MySQL, o una base NoSQL.

## La decisión

- **Front:** Angular 22 con componentes standalone y signals para el estado. RxJS solo donde haga falta, como en las peticiones HTTP.
- **Estilos:** Bootstrap para maquetar y Tailwind para personalizar. Se pueden usar a la vez, pero hay que evitar que choquen: Bootstrap queda para la estructura y los componentes, y Tailwind para los detalles.
- **Back:** Java con Spring Boot y API REST. No uso GraphQL.
- **Base de datos:** PostgreSQL con PostGIS, para consultas del tipo «sitios a menos de 50 km». Si hace falta algo flexible, como logs, se valorará una base NoSQL.

## Lo que cuesta

Bootstrap y Tailwind a la vez aumentan el peso de la web y piden disciplina para no mezclar clases. Habrá que comprobarlo con el tamaño real del paquete.

---

[Anterior](02-usuario-y-alcance.md) · [Índice](README.md) · [Siguiente](04-monolito-modular-hexagonal.md)
