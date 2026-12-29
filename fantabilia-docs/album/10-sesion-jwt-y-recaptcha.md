# 10. Sesión con JWT en cookie y reCAPTCHA

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

La web tiene cuentas de usuario (registro propio y Google) y modo invitado. Hay que decidir cómo se guarda la sesión y cómo se protegen los formularios de bots.

## Las opciones

- **Sesión:** sesión tradicional en el servidor, o JWT en `localStorage`, o JWT en cookie.
- **Protección de formularios:** reCAPTCHA, Cloudflare Turnstile o hCaptcha.

## La decisión

JWT en una cookie `HttpOnly`, `Secure` y `SameSite`, con un token de corta duración y un refresh token. La cookie protege el token de ataques XSS. Obliga a configurar CORS con credenciales y a que front y back compartan dominio o subdominio.

Para los formularios, reCAPTCHA.

## Lo que cuesta

reCAPTCHA hace que Google rastree al visitante, así que hay que incluirlo en el consentimiento de cookies y en la política de privacidad. Si resulta problemático para el RGPD, Cloudflare Turnstile o hCaptcha son alternativas más respetuosas.

---

[Anterior](09-apis-gratuitas.md) · [Índice](README.md) · [Siguiente](11-donde-se-despliega.md)
