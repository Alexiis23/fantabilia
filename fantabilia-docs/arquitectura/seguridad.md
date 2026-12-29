# Seguridad y privacidad

**Estado:** borrador. Parte de la [decisión 10](../album/10-sesion-jwt-y-recaptcha.md). No es asesoramiento legal: los textos legales hay que revisarlos antes de publicar la web.

## La sesión

```mermaid
sequenceDiagram
  actor P as Persona
  participant A as Angular
  participant B as Spring
  P->>A: Correo y contraseña
  A->>B: POST /api/auth/entrar
  B-->>A: Dos cookies: acceso y renovación
  A->>B: Peticiones (la cookie viaja sola)
  B-->>A: 401 cuando caduca el acceso
  A->>B: POST /api/auth/renovar
  B-->>A: Cookies nuevas, y la renovación anterior deja de valer
```

| Pieza | Cómo |
|---|---|
| Token de acceso | JWT de 15 minutos en una cookie `HttpOnly`, `Secure` y `SameSite=Lax` |
| Token de renovación | 30 días, un solo uso, limitado a `/api/auth`. En la base de datos se guarda solo su hash |
| Contraseñas | Hash con BCrypt o Argon2, nunca en claro |
| CSRF | Token en una cookie `XSRF-TOKEN` que Angular devuelve en una cabecera |
| CORS | Solo el dominio del front, con credenciales |
| Permisos | Se comprueban en el back. Ocultar un botón en Angular no protege nada |
| Intentos | Límite por IP y por cuenta en entrar y registrarse |

Las duraciones son una propuesta.

## Claves

Van en variables de entorno, nunca en el repositorio. Cuando exista el código habrá un `.env.example` con los nombres y sin valores, y `.env` estará en `.gitignore`.

## Qué datos personales hay

| Dato | Para qué | Hasta cuándo |
|---|---|---|
| Correo | Entrar y recuperar la cuenta | Hasta que se borra la cuenta |
| Contraseña, como hash | Entrar | Hasta que se borra la cuenta |
| Identificador de Google | Entrar con Google, si se usa | Hasta que se borra la cuenta |
| Idioma y modo sin spoilers | Preferencias | Hasta que se borra la cuenta |
| Viajes y fechas | Calendario y pasaporte | Hasta que se borran |
| Sesiones | Mantener la sesión y poder cerrarla | 30 días |

No se guardan nombre, teléfono, ubicación ni datos de pago.

## Cookies

| Cookie | Tipo | ¿Pide permiso? |
|---|---|---|
| Sesión y CSRF | Necesarias | No |
| La propia elección de cookies | Necesaria | No |
| reCAPTCHA | De terceros | Sí |

**Problema abierto con reCAPTCHA:** si alguien rechaza sus cookies, no puede registrarse. Hay que ofrecer otra vía o cambiar a Turnstile o hCaptcha, como ya apunta la decisión 10.

## Huecos encontrados al revisar el diseño

- **Recuperar la contraseña.** La pantalla de [entrar](../diseno/wireframes/pantallas.md#entrar-o-registrarse) lo ofrece, pero no está en los [requisitos](../producto/requisitos.md) ni en la [API](../api/README.md), y falta elegir con qué se envían los correos. La tabla `token` ya está preparada.
- **Teselas del mapa.** El proveedor recibe la IP de quien abre el mapa. Hay que decirlo en la política de privacidad.

## Derechos de la persona

Desde el perfil se podrán descargar los datos en un archivo, corregirlos y borrar la cuenta con todos sus viajes (RF-24).

---

[Anterior: arquitectura](README.md) · [Siguiente: despliegue](despliegue.md)
