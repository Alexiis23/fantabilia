# Front

This project was generated using [Angular CLI](https://github.com/angular/angular-cli) version 22.3.2.

## Development server

To start a local development server, run:

```bash
ng serve
```

Once the server is running, open your browser and navigate to `http://localhost:4200/`. The application will automatically reload whenever you modify any of the source files.

## Code scaffolding

Angular CLI includes powerful code scaffolding tools. To generate a new component, run:

```bash
ng generate component component-name
```

For a complete list of available schematics (such as `components`, `directives`, or `pipes`), run:

```bash
ng generate --help
```

## Building

To build the project run:

```bash
ng build
```

This will compile your project and store the build artifacts in the `dist/` directory. By default, the production build optimizes your application for performance and speed.

## Running unit tests

To execute unit tests with the [Vitest](https://vitest.dev/) test runner, use the following command:

```bash
ng test
```

## Running end-to-end tests

For end-to-end (e2e) testing, run:

```bash
ng e2e
```

Angular CLI does not come with an end-to-end testing framework by default. You can choose one that suits your needs.

## Estilos

Todo se escribe con clases de Tailwind. La pregunta para saber dónde va algo es **quién lo usa**:

```
src/
├── styles.css            índice: solo importa los de abajo
├── styles/
│   ├── fuentes.css       Fraunces e Inter
│   ├── tokens.css        colores, letra y medidas: los valores se cambian aquí
│   ├── base.css          etiquetas HTML sin clases: h1, body, foco
│   └── utilidades.css    clases propias: contenedor, antetitulo, sobre-oscuro
└── app/
    ├── shared/           lo que usa más de una carpeta, una subcarpeta por pieza
    ├── guia-de-estilos/  enseña todas las piezas juntas
    └── obras/, guias/…   una carpeta por sección, con lo que solo usa ella
```

1. Una pieza nace en la carpeta de su sección. Cuando la necesita una segunda sección, se mueve a `shared`.
2. `shared` no importa nada de las secciones, y una sección no importa nada de otra.
3. No se escriben colores ni tamaños a mano (`#4e2a72`, `text-[17px]`). Si falta un valor, se añade a `tokens.css`.
4. Las clases se escriben enteras. `'bg-' + color` no funciona, porque Tailwind busca el texto literal.
5. Lo particular de una página va en su misma carpeta. Si no basta con Tailwind, en un `.css` junto a su componente, con los valores de `tokens.css`: `var(--color-oro)`.

El porqué está en la [decisión 26](../../fantabilia-docs/album/26-donde-van-los-estilos.md).

Las piezas se ven en `http://localhost:4200/guia-de-estilos`. Al crear una en `shared`, se añade también ahí.

## Additional Resources

For more information on using the Angular CLI, including detailed command references, visit the [Angular CLI Overview and Command Reference](https://angular.dev/tools/cli) page.
