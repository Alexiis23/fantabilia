# 21. Panel, páginas legales y 404

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

Eran las últimas páginas sin diseño: el panel para editar el catálogo, una plantilla para aviso legal, privacidad, cookies y créditos, y la página de error 404.

## Las opciones

| Página | A. La redacción | B. Lo que falta | C. El ensayo |
|---|---|---|---|
| Panel | Tabla con buscador y formulario al lado | Cola de cosas por completar, una a una | Formulario con vista previa en español e inglés |
| Legales | Artículo con índice y el texto entero | Resumen en tarjetas y texto plegado | Los cuatro documentos en un lateral, con «Resumen» o «Texto completo» |
| 404 | «Este decorado ya no existe» | «Aquí había una ciudad», que aparece y desaparece | «Te has salido del plano», que se ilumina con el ratón |

Todas están en [propuestas](../diseno/wireframes/propuestas.md#panel-legales-y-404).

## La decisión

- **Panel A.** Sirve para buscar y corregir deprisa. Al editar un campo queda bloqueado y la sincronización no lo toca, como pide la [decisión 12](12-datos-sincronizados-y-editados.md). También avisa de si el lugar se recomienda en viajes y, si no, por qué.
- **Legales C.** Quien tiene prisa lee el resumen, y el texto completo está en el mismo sitio.
- **404 A.** Mantiene el tono de la web y ofrece dos salidas: Obras e Inicio.

El resultado está en [pantallas elegidas](../diseno/wireframes/pantallas.md#panel-legales-y-404).

## Lo que cuesta

- Del panel solo está dibujada la sección Lugares. Faltan Pendientes, Obras, Rodajes, Guías, Zonas, Imágenes y Sincronización, además de crear, borrar y el aviso cuando falla la sincronización.
- El filtro «Incompletos» cuenta los lugares sin horario, y la [API](../api/README.md) todavía no los devuelve como pendientes.
- Los textos legales son un borrador: faltan el titular, el correo de contacto y la fecha, y alguien tiene que revisarlos.
- **Sin resolver:** quien rechaza las cookies de reCAPTCHA no puede registrarse. Hay que elegir otra protección, como Turnstile o hCaptcha, u ofrecer otra vía. Afecta a la [decisión 10](10-sesion-jwt-y-recaptcha.md).
- El logotipo de TMDB va en un hueco: hay que poner el oficial.

---

[Anterior](20-viajes-y-cuenta.md) · [Índice](README.md) · [Siguiente](22-el-planificador-y-su-mapa.md)
