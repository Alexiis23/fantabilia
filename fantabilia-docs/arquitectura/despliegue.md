# Despliegue

**Estado:** plan. Parte de la [decisión 11](../album/11-donde-se-despliega.md). Falta elegir dónde va el back.

```mermaid
flowchart LR
  G["GitHub"] -->|"cada cambio en main"| V["Vercel: front con SSR"]
  G -->|"imagen de Docker"| H["Servicio por elegir: back"]
  U["Navegador"] --> V
  V -->|"/api"| H
  H --> N[("Neon o Supabase: PostgreSQL con PostGIS")]
```

Vercel reenvía `/api` al back. Así front y back comparten dominio y las cookies de sesión funcionan sin configuración especial.

## Entornos

| Entorno | Para qué | Datos |
|---|---|---|
| Local | Programar | PostgreSQL con PostGIS en Docker, con el catálogo inicial |
| Vista previa | Revisar un cambio antes de unirlo | Datos de prueba |
| Producción | La web pública | Datos reales |

## Variables de entorno previstas

| Variable | Dónde | Para qué |
|---|---|---|
| `DB_URL`, `DB_USER` y `DB_PASSWORD` | Back | Conexión a la base de datos. Sin ellas usa la de Docker |
| `JWT_SECRET` | Back | Firmar la sesión |
| `FRONT_ORIGIN` | Back | Origen permitido en CORS |
| `TMDB_API_KEY` | Back | Datos de las obras |
| `OPENTRIPMAP_API_KEY` | Back | Sitios turísticos |
| `TRAVELPAYOUTS_TOKEN` | Back | Precio de vuelos |
| `GOOGLE_CLIENT_ID` | Back y front | Entrar con Google |
| `RECAPTCHA_SECRET` | Back | Proteger formularios |
| `CLOUDINARY_URL` | Back | Imágenes |
| `BACK_URL` | Front | Adónde se reenvía `/api` |

## Antes de publicar

- [ ] El back responde después de estar dormido, o se avisa mientras arranca.
- [ ] Flyway sabe qué tablas existen ya en la base de datos de internet, para no intentar crearlas otra vez.
- [ ] Las cookies funcionan con el dominio definitivo.
- [ ] Hay copia de seguridad de la base de datos y se ha probado a restaurarla.
- [ ] Están la página de créditos, la de privacidad y el aviso de TMDB.
- [ ] Las pruebas pasan.

---

[Anterior: seguridad](seguridad.md) · [Arquitectura](README.md)
