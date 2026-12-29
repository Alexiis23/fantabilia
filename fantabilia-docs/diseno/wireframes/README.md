# Wireframes y pantallas

Cómo se ve cada página de la web. Hay capturas en color y en blanco y negro, y prototipos que se pueden probar.

| Documento | Qué hay |
|---|---|
| [Pantallas elegidas](pantallas.md) | El diseño que se va a construir, página a página |
| [Propuestas del planificador](planificador.md) | Las seis versiones y el recorrido que se probaron |
| [Propuestas que se compararon](propuestas.md) | Las versiones que se dibujaron antes de decidir |

## Estado de cada página

| Página | Diseño | Prototipo | Decisión |
|---|---|---|---|
| Inicio | Elegido, falta el menú nuevo y llevarlo al estilo de las demás | [Figma](https://www.figma.com/design/lnaqyD5VlCjUx1KYVi0cvH) | [15](../../album/15-pantalla-de-inicio.md) |
| Planificador | Elegido | [Empezar](prototipos/pantallas/planificador.html) y [tu ruta](prototipos/pantallas/planificador-ruta.html) | [22](../../album/22-el-planificador-y-su-mapa.md) |
| Obras | Elegido | [Abrir](prototipos/pantallas/obras.html) | [19](../../album/19-obras-y-guias.md) |
| Ficha de una obra | Elegido | [Abrir](prototipos/pantallas/ficha-de-obra.html) | [19](../../album/19-obras-y-guias.md) |
| Guías | Elegido | [Abrir](prototipos/pantallas/guias.html) | [19](../../album/19-obras-y-guias.md) |
| Guía de un destino | Elegido | [Abrir](prototipos/pantallas/guia-de-destino.html) | [19](../../album/19-obras-y-guias.md) |
| Viajes predefinidos | Elegido | [Abrir](prototipos/pantallas/viajes.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Viaje de ejemplo | Elegido | [Abrir](prototipos/pantallas/viaje-de-ejemplo.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Entrar o registrarse | Elegido | [Abrir](prototipos/pantallas/entrar.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Viajes guardados | Elegido | [Abrir](prototipos/pantallas/viajes-guardados.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Calendario | Elegido | [Abrir](prototipos/pantallas/calendario.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Pasaporte | Elegido | [Abrir](prototipos/pantallas/pasaporte.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Perfil | Elegido | [Abrir](prototipos/pantallas/perfil.html) | [20](../../album/20-viajes-y-cuenta.md) |
| Panel | Elegido, solo la sección Lugares | [Abrir](prototipos/pantallas/panel.html) | [21](../../album/21-panel-legales-y-404.md) |
| Páginas legales | Elegido, texto por revisar | [Abrir](prototipos/pantallas/legales.html) | [21](../../album/21-panel-legales-y-404.md) |
| No encontrada | Elegido | [Abrir](prototipos/pantallas/no-encontrada.html) | [21](../../album/21-panel-legales-y-404.md) |

Para todas falta dibujar los estados de carga y de error, la versión de tablet y la versión en inglés.

## Cómo probar los prototipos

Descarga el repositorio y abre en el navegador cualquier archivo `.html` de la carpeta [`prototipos`](prototipos). No hay que instalar nada. Las pantallas elegidas están en `prototipos/pantallas` y se enlazan entre sí: se puede empezar por `obras.html`. Si añades `?wireframe=1` al final de la dirección, la página se ve en blanco y negro.

- Los viajes, fechas, precios, restaurantes y hoteles son **de ejemplo**, y las posiciones del mapa son aproximadas.
- Los mapas de las pantallas elegidas están redibujados a partir de OpenStreetMap, con licencia ODbL. La cita sobre el mapa no se puede quitar.
- Los textos entre corchetes son datos que faltan.
- Nada se guarda al cerrar la página.
- `prototipo.js` es un motor mínimo solo para enseñar el diseño. No es código de la web, que se hará en Angular.
- Las ilustraciones son propias.
- Las fuentes son Fraunces e Inter, con licencia SIL Open Font License, incluida en `prototipos/fuentes`.

## Dónde está cada archivo

```
wireframes/
├── pantallas.md, planificador.md, propuestas.md
├── img/
│   ├── pantallas/       las elegidas: escritorio y móvil; las que acaban en -bn, en blanco y negro
│   ├── planificador/    color y blanco-y-negro
│   └── propuestas/      las que se compararon
└── prototipos/
    ├── pantallas/       las elegidas, con sus ilustraciones y sus mapas
    └── 0-columnas.html … 6-recorrido.html
```

---

[Diseño](../README.md)
