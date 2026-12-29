# Documentación de Fantabilia

Todo lo que hay que saber del proyecto, ordenado por la pregunta que responde. Si es la primera vez que entras, empieza por la [memoria](memoria.md).

| Carpeta | Pregunta que responde | Estado |
|---|---|---|
| [Memoria](memoria.md) | ¿Qué es Fantabilia y cómo ha llegado hasta aquí? | Al día |
| [Álbum](album/README.md) | ¿Por qué se decidió cada cosa? | Al día, falta cerrar la 17 y la 18 |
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
3. Si cambia una decisión, se escribe una página nueva y se marca la antigua.
4. Los diagramas se escriben en Mermaid, para poder editarlos como texto.

## Lo que falta

| Qué | De qué depende |
|---|---|
| Elegir la versión definitiva del planificador ([17](album/17-propuestas-del-planificador.md) y [18](album/18-como-sugiere-la-ruta.md)) | Una decisión |
| Fechas reales y horas en la [planificación](producto/planificacion.md) | La fecha de entrega |
| Dónde se aloja el back ([11](album/11-donde-se-despliega.md)) | Una decisión |
| Aprobar los [cambios en los datos](datos/README.md#cambios-que-pide-el-diseño) que pide el diseño | Una decisión |
| Registro de quien no acepta reCAPTCHA ([21](album/21-panel-legales-y-404.md)) | Una decisión |
| Resto de secciones del panel, y estados de carga y de error | Diseño |
| Pasar el planificador al estilo de las pantallas nuevas | Elegir su versión |
| Textos legales revisados | Los datos del titular y una revisión |
| Capturas del inicio en móvil y tablet, y su menú actualizado | Diseño |
| Resultados de las [pruebas](pruebas/README.md) | El código |
| Guía de instalación y manual de uso | El código |
| Licencia del código | Una decisión |
| Conclusiones de la memoria | El final del proyecto |
