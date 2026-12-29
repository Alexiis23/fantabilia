# Documentación de Fantabilia

Todo lo que hay que saber del proyecto, ordenado por la pregunta que responde. Si es la primera vez que entras, empieza por la [memoria](memoria.md).

| Carpeta | Pregunta que responde | Estado |
|---|---|---|
| [Memoria](memoria.md) | ¿Qué es Fantabilia y cómo ha llegado hasta aquí? | Al día |
| [Álbum](album/README.md) | ¿Por qué se decidió cada cosa? | Al día |
| [Cambios realizados](cambios.md) | ¿Qué ha cambiado de idea? | Al día |
| [Producto](producto/README.md) | ¿Qué hace la web y en qué orden se construye? | Borrador |
| [Diseño](diseno/README.md) | ¿Cómo se ve y cómo se usa? | Al día |
| [Datos](datos/README.md) | ¿Qué se guarda y de dónde sale? | Borrador |
| [Arquitectura](arquitectura/README.md) | ¿Cómo está construida por dentro? | Borrador |
| [API](api/README.md) | ¿Cómo hablan el front y el back? | Borrador |
| [Pruebas](pruebas/README.md) | ¿Cómo se sabe que funciona? | Plan, sin resultados todavía |
| [Referencias](referencias.md) | ¿En qué se apoya? | Al día |

**Borrador** quiere decir que está redactado a partir de las decisiones del álbum, pero falta revisarlo y contrastarlo con el código.

## Cómo está organizada

```
fantabilia-docs/
├── README.md            este índice
├── memoria.md           el proyecto de principio a fin
├── cambios.md           qué ha cambiado de idea por el camino
├── referencias.md
├── album/               una página por decisión, no se borran
├── producto/            mapa de sitio, requisitos y planificación
├── diseno/
│   ├── ui-kit/          colores, letra, componentes y tokens.css
│   └── wireframes/      pantallas elegidas, propuestas y prototipos
├── datos/               modelo, fuentes y esquema.sql
├── arquitectura/        estructura, seguridad y despliegue
├── api/                 endpoints
└── pruebas/             plan de pruebas
```

## Normas para escribir aquí

1. **Cada dato vive en un solo sitio.** Los demás documentos lo enlazan, no lo copian.
2. **Las decisiones van al álbum.** El resto de documentos cuenta cómo son las cosas ahora.
3. Si cambia una decisión, se escribe una página nueva, se marca la antigua y se apunta en [cambios realizados](cambios.md).
4. Los diagramas se escriben en Mermaid, para poder editarlos como texto.

## Lo que falta

### Antes de escribir código

Son decisiones que cambian la estructura del proyecto. Cambiarlas después cuesta más.

| N.º | Qué | Propuesta |
|---|---|---|
| 1 | Aprobar los [cambios en los datos](datos/README.md#cambios-que-pide-el-diseño) que pide el diseño y pasarlos a `esquema.sql` | Las cuatro propuestas de la tabla |
| 2 | Cómo se protege el registro sin depender de reCAPTCHA ([21](album/21-panel-legales-y-404.md)) | Cloudflare Turnstile, tras revisar sus condiciones |
| 3 | [Recuperar la contraseña](arquitectura/seguridad.md#huecos-encontrados-al-revisar-el-diseño): añadirlo a requisitos y API, y elegir el servicio de correo | Incluirlo como «Importante» |
| 4 | Cómo se organiza el código: un repositorio o dos, versiones de Java y Spring Boot, Maven o Gradle, migraciones y textos en dos idiomas | Un repositorio con `front` y `back`, Maven, Flyway y Transloco |
| 5 | Fechas y horas de la [planificación](producto/planificacion.md) | Contar hacia atrás desde la entrega |

### Comprobar en la primera semana

| Qué | Por qué |
|---|---|
| Contar en Wikidata, con consultas, los lugares de cada obra | La [primera revisión](datos/fuentes.md#qué-hay-en-wikidata) dice que faltan muchos y que los nombres de la historia hay que ponerlos a mano |
| Una página vacía desplegada con SSR, back en Docker, base de datos y cookies | Obliga a elegir [dónde va el back](album/11-donde-se-despliega.md) |
| Teselas del mapa con los colores propios ([22](album/22-el-planificador-y-su-mapa.md)) | Falta elegir proveedor |

### Se puede hacer mientras se programa

| Qué | Cuándo hace falta |
|---|---|
| Inicio con el estilo y el menú nuevos | Semana 2 |
| Estados de carga, vacío y error, y versión de tablet | Con cada pantalla |
| Resto de secciones del panel | Semana 7 |
| Ilustraciones o fotos de los lugares que no tienen | Con el contenido real |
| Textos en inglés | Con cada pantalla |
| Textos legales revisados y logotipo oficial de TMDB | Antes de publicar |
| Licencia del código | Antes de publicar |
| Resultados de las [pruebas](pruebas/README.md), guía de instalación y manual de uso | Con el código |
| Conclusiones de la memoria | Al final |
