# Pruebas

**Estado:** plan. El código acaba de empezar y todavía no hay resultados.

| Tipo | Qué comprueba | Con qué |
|---|---|---|
| Unitarias del back | Reglas del dominio: colocar una parada, ritmo, estados del viaje | JUnit |
| Integración del back | Consultas con PostGIS y permisos de cada ruta | Testcontainers |
| Adaptadores | Qué pasa si un servicio externo tarda o falla | Respuestas simuladas |
| Unitarias del front | Almacén del planificador, pipes y directivas | El que traiga Angular |
| De punta a punta | Los casos de uso principales | Playwright |
| Accesibilidad | Contraste, etiquetas y teclado | axe, Lighthouse y a mano |

## Lo que no puede fallar

| Código | Prueba | Requisito | Resultado |
|---|---|---|---|
| P-01 | Añadir una parada la pone donde menos camino suma | RF-11 | Pendiente |
| P-02 | Una parada que no cabe queda en «Por colocar» | RF-12 | Pendiente |
| P-03 | Deshacer deja el viaje igual que antes | RF-12 | Pendiente |
| P-04 | El borrador sobrevive al registro | RF-13 | Pendiente |
| P-05 | Un lugar sensible nunca sale en las sugerencias | RF-05 | Pendiente |
| P-06 | Con el modo sin spoilers no se ve ninguno | RF-04 | Pendiente |
| P-07 | La sincronización respeta los campos bloqueados | RF-07 | Pendiente |
| P-08 | Nadie puede ver ni cambiar el viaje de otra persona | RF-13 | Pendiente |
| P-09 | Si cae Overpass, el plan sigue funcionando | RNF-05 | Pendiente |
| P-10 | Se puede montar un viaje entero solo con el teclado | RNF-02 | Pendiente |
| P-11 | Una guía que no existe devuelve un 404 real | RNF-04 | Pendiente |
| P-12 | Borrar la cuenta borra sus viajes | RF-24 | Pendiente |

## Prueba con personas

Antes de cerrar el diseño, pedir a 3 o 5 personas que monten un viaje con el [prototipo del planificador](../diseno/wireframes/prototipos/pantallas/planificador.html), sin ayudarlas. Anotar dónde se paran, qué no entienden y si saben qué les falta por decidir.

---

[Volver a la documentación](../README.md)
