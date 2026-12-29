# Requisitos

**Estado:** borrador. Sale de las decisiones del álbum.

**Prioridad:** *Imprescindible*, sin esto no hay proyecto. *Importante*, debería estar. *Si da tiempo*, se puede quitar sin romper nada.

## Quién usa la web

| Persona | Qué puede hacer |
|---|---|
| Invitado | Ver el catálogo y montar un viaje en el planificador, sin guardarlo |
| Usuario | Lo anterior, y guardar viajes, ver su calendario y su pasaporte |
| Administrador | Lo anterior, y editar el catálogo y lanzar la sincronización |

## Lo que hace

| Código | Requisito | Prioridad | Bloque |
|---|---|---|---|
| RF-01 | Ver las obras y filtrarlas por tipo y por nombre | Imprescindible | A |
| RF-02 | Ver la ficha de una obra con sus lugares de rodaje | Imprescindible | A |
| RF-03 | Ver la guía de un destino con todas las obras rodadas allí | Imprescindible | A |
| RF-04 | Ocultar los spoilers y revelarlos uno a uno | Imprescindible | A |
| RF-05 | Avisar de los lugares privados, peligrosos o que ya no existen, y no recomendarlos | Imprescindible | A |
| RF-06 | Usar la web en español e inglés | Imprescindible | A |
| RF-07 | Importar obras de TMDB y lugares de Wikidata sin pisar lo editado a mano | Imprescindible | B |
| RF-08 | Registrarse y entrar con correo | Imprescindible | C |
| RF-09 | Entrar con Google | Si da tiempo | C |
| RF-10 | Elegir serie, zona, días y ritmo en el planificador | Imprescindible | C |
| RF-11 | Recibir sugerencias por popularidad y por cercanía a lo elegido | Imprescindible | C |
| RF-12 | Añadir, reordenar, mover de día y quitar paradas, y deshacer | Imprescindible | C |
| RF-13 | Guardar el viaje y volver a abrirlo | Imprescindible | C |
| RF-14 | Copiar un viaje predefinido y modificarlo | Importante | C |
| RF-15 | Ver los viajes planeados en un calendario | Importante | C |
| RF-16 | Ver en el pasaporte los lugares de los viajes hechos | Importante | C |
| RF-17 | Ver el recorrido de un día en un mapa | Importante | D |
| RF-18 | Buscar restaurantes cerca de una parada | Importante | D |
| RF-19 | Buscar alojamiento céntrico para las paradas, con enlace para reservar | Importante | D |
| RF-20 | Ver un precio orientativo del vuelo, con enlace para comprar | Si da tiempo | D |
| RF-21 | Elegir obra y lugar en un globo interactivo | Si da tiempo | D |
| RF-22 | Editar obras, lugares, rodajes y guías desde un panel | Importante | E |
| RF-23 | Aceptar o rechazar las cookies que no son necesarias | Imprescindible | C |
| RF-24 | Descargar los datos de la cuenta y borrarla | Imprescindible | C |

## Cómo tiene que ser

| Código | Requisito | Cómo se comprueba |
|---|---|---|
| RNF-01 | Contraste AA en todos los textos | axe o Lighthouse |
| RNF-02 | Todo se puede usar con teclado, también reordenar paradas | Prueba a mano |
| RNF-03 | Funciona desde 360 px de ancho sin desplazamiento lateral | Prueba a mano |
| RNF-04 | Las páginas públicas llegan ya escritas desde el servidor, con su título y descripción | Ver el código fuente |
| RNF-05 | Si falla un servicio externo, el resto de la página sigue funcionando | Prueba cortando el servicio |
| RNF-06 | Se respetan los límites de los servicios gratuitos | Registro de peticiones |
| RNF-07 | Las contraseñas se guardan cifradas con hash y las claves no están en el repositorio | Revisión |
| RNF-08 | Cada imagen muestra su autor y su licencia | Prueba a mano |

## Casos de uso principales

### CU-01. Montar un viaje desde una serie

- **Quién:** invitado o usuario.
- **Pasos:** elige una obra, una zona, los días y el ritmo; añade una sugerencia; la ruta y las sugerencias se actualizan; repite hasta que le gusta.
- **Si algo cambia:** si no cabe en ningún día, la parada queda en «Por colocar». Si falla la búsqueda de restaurantes, se avisa y se ofrece reintentar.
- **Al acabar:** hay un borrador en el navegador.

### CU-02. Guardar el viaje

- **Quién:** invitado que se registra, o usuario.
- **Pasos:** pulsa «Guardar viaje»; si no tiene sesión, entra o se registra; vuelve al mismo borrador, ya guardado.
- **Si algo cambia:** si el registro falla, el borrador no se pierde.
- **Al acabar:** el viaje está en «Mis viajes», como deseado o planeado según tenga fechas.

### CU-03. Corregir un dato importado

- **Quién:** administrador.
- **Pasos:** edita un campo de un lugar; el campo queda bloqueado.
- **Al acabar:** la siguiente sincronización actualiza los demás campos y respeta ese ([decisión 12](../album/12-datos-sincronizados-y-editados.md)).

## Lo que no hace

Vender ni cobrar, reseñas y fotos de usuarios, videojuegos, anime y libros, analítica y modo oscuro.

---

[Anterior: mapa de sitio](mapa-de-sitio.md) · [Producto](README.md) · [Siguiente: planificación](planificacion.md)
