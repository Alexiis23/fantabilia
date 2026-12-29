# Mapa de sitio y recorrido del viaje

El porqué está en la [decisión 16](../album/16-mapa-de-sitio-y-recorrido.md).

## Mapa de sitio

![Mapa de sitio de Fantabilia](img/mapa-de-sitio.png)

La versión editable está en la [pizarra](https://claude.ai/artifact/LWKRjwaku264AwDoY7TYqn), que de momento es privada.

### Páginas

Todas las direcciones llevan delante el idioma: `/es` o `/en`.

| Página | Ruta | Quién entra | Dónde se genera |
|---|---|---|---|
| Inicio | `/` | Todos | Servidor |
| Obras | `/obras` | Todos | Servidor |
| Ficha de una obra | `/obras/:obra` | Todos | Servidor |
| Guías | `/guias` | Todos | Servidor |
| Guía de un destino | `/guias/:lugar` | Todos | Servidor |
| Viajes predefinidos | `/viajes` | Todos | Servidor |
| Viaje de ejemplo | `/viajes/:viaje` | Todos | Servidor |
| Planificador | `/planificador` | Todos | Navegador |
| Viajes guardados | `/mis-viajes/guardados` | Con cuenta | Navegador |
| Calendario | `/mis-viajes/calendario` | Con cuenta | Navegador |
| Pasaporte | `/mis-viajes/pasaporte` | Con cuenta | Navegador |
| Entrar o registrarse | `/entrar` | Todos | Navegador |
| Perfil | `/perfil` | Con cuenta | Navegador |
| Panel | `/admin` | Administrador | Navegador |
| Aviso legal, privacidad, cookies y créditos | `/legal/:pagina` | Todos | Servidor |
| No encontrada | cualquier otra | Todos | Servidor, con código 404 |

Cómo se ve cada una está en [wireframes](../diseno/wireframes/README.md).

**Menú principal:** Obras, Guías, Viajes, Planificador y Mis viajes.

Las páginas que tienen que salir en Google se generan en el servidor ([decisión 05](../album/05-renderizado-en-servidor.md)). Las demás son personales o muy interactivas y se cargan en el navegador.

## Recorrido del viaje

![Pasos desde elegir una obra hasta el pasaporte, y qué se busca en cada pestaña](img/recorrido-del-viaje.png)

Cómo se eligen las sugerencias y se monta la ruta está en la [decisión 18](../album/18-como-sugiere-la-ruta.md).

### Estados de un viaje

```mermaid
stateDiagram-v2
  [*] --> Deseado: se guarda sin fechas
  Deseado --> Planeado: se ponen fechas
  Planeado --> Deseado: se quitan las fechas
  Planeado --> Hecho: la persona lo marca
  Hecho --> [*]
```

- **Deseado:** todavía no tiene fechas.
- **Planeado:** tiene fechas y sale en el calendario, aunque no haya nada reservado.
- **Hecho:** sus lugares pasan al pasaporte.

---

[Producto](README.md) · [Siguiente: requisitos](requisitos.md)
