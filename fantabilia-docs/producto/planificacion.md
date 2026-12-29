# Planificación

**Estado:** propuesta. El proyecto dura dos meses, así que se reparte en ocho semanas. Faltan las fechas reales.

| Semana | Bloque | Al terminar se puede… | Fechas |
|---|---|---|---|
| 1 | Base | Abrir la web en los dos idiomas y recorrer sus páginas vacías | Por poner |
| 2 | A. Catálogo | Ver obras, fichas y guías con datos de prueba | Por poner |
| 3 | B. Servidor y datos | Ver ese catálogo desde la base de datos | Por poner |
| 4 | C. Cuenta | Registrarse, entrar y aceptar cookies | Por poner |
| 5 | C. Planificador | Montar, reordenar y guardar un viaje | Por poner |
| 6 | D. Mapa y cercanos | Ver el mapa del día, restaurantes y alojamientos | Por poner |
| 7 | E. Panel | Editar el catálogo | Por poner |
| 8 | F. Pulido y entrega | Usar la web definitiva y presentar el proyecto | Por poner |

## Qué se quita primero si falta tiempo

1. El globo (RF-21).
2. El precio de los vuelos (RF-20): se queda en un enlace.
3. Entrar con Google (RF-09).
4. El panel (RF-22): los datos se cargan con archivos.

## Riesgos

| Riesgo | Qué se hace |
|---|---|
| Wikidata tiene pocos lugares de rodaje | Comprobarlo en la semana 1 con las cuatro obras de la portada y completar a mano |
| El despliegue con SSR, Docker y cookies da problemas | Desplegar una página vacía en la semana 1, no al final |
| Un servicio gratuito cambia o cierra | Está detrás de una interfaz y se puede cambiar ([decisión 04](../album/04-monolito-modular-hexagonal.md)) |
| El planificador se alarga | Hacer primero añadir, mover y guardar; las sugerencias por cercanía después |

---

[Anterior: requisitos](requisitos.md) · [Producto](README.md)
