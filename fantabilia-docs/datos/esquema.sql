-- Fantabilia · esquema de la base de datos (borrador)
-- PostgreSQL con PostGIS. Explicación en README.md

CREATE EXTENSION IF NOT EXISTS postgis;

-- ---------------------------------------------------------------- Tipos
CREATE TYPE idioma        AS ENUM ('es', 'en');
CREATE TYPE tipo_obra     AS ENUM ('pelicula', 'serie');
CREATE TYPE acceso_lugar  AS ENUM ('libre', 'restringido', 'propiedad_privada', 'plato');
CREATE TYPE tipo_bloque   AS ENUM ('historia', 'curiosidad', 'consejo', 'respeto');
CREATE TYPE estado_viaje  AS ENUM ('deseado', 'planeado', 'hecho');
CREATE TYPE momento_dia   AS ENUM ('manana', 'comida', 'tarde', 'cena', 'noche');
CREATE TYPE tipo_opcion   AS ENUM ('vuelo', 'alojamiento', 'restaurante');
CREATE TYPE rol_usuario   AS ENUM ('usuario', 'administrador');

-- ---------------------------------------------------------------- Catálogo
CREATE TABLE aeropuerto (
  iata      CHAR(3) PRIMARY KEY,
  nombre    TEXT NOT NULL,
  posicion  GEOGRAPHY(Point, 4326) NOT NULL
);

CREATE TABLE zona (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug        TEXT NOT NULL UNIQUE,
  pais        CHAR(2) NOT NULL,
  centro      GEOGRAPHY(Point, 4326) NOT NULL,
  aeropuerto  CHAR(3) REFERENCES aeropuerto (iata)
);

CREATE TABLE zona_traduccion (
  zona_id  BIGINT NOT NULL REFERENCES zona (id) ON DELETE CASCADE,
  idioma   idioma NOT NULL,
  nombre   TEXT NOT NULL,
  PRIMARY KEY (zona_id, idioma)
);

CREATE TABLE obra (
  id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  tipo              tipo_obra NOT NULL,
  anio              SMALLINT,
  fuente            TEXT NOT NULL DEFAULT 'manual',
  external_id       TEXT,
  campos_bloqueados TEXT[] NOT NULL DEFAULT '{}',
  sincronizado_en   TIMESTAMPTZ,
  UNIQUE (fuente, external_id)
);

CREATE TABLE obra_traduccion (
  obra_id   BIGINT NOT NULL REFERENCES obra (id) ON DELETE CASCADE,
  idioma    idioma NOT NULL,
  titulo    TEXT NOT NULL,
  sinopsis  TEXT,
  PRIMARY KEY (obra_id, idioma)
);

CREATE TABLE lugar (
  id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  zona_id           BIGINT NOT NULL REFERENCES zona (id),
  posicion          GEOGRAPHY(Point, 4326) NOT NULL,
  acceso            acceso_lugar NOT NULL DEFAULT 'libre',
  decorado_existe   BOOLEAN NOT NULL DEFAULT TRUE,
  sensible          BOOLEAN NOT NULL DEFAULT FALSE,
  popularidad       NUMERIC(4, 3) NOT NULL DEFAULT 0 CHECK (popularidad BETWEEN 0 AND 1),
  destacado         BOOLEAN NOT NULL DEFAULT FALSE,
  -- se calcula solo: así ninguna consulta puede olvidarse de la regla
  recomendable      BOOLEAN GENERATED ALWAYS AS (acceso = 'libre' AND decorado_existe AND NOT sensible) STORED,
  web               TEXT,
  fuente            TEXT NOT NULL DEFAULT 'manual',
  external_id       TEXT,
  campos_bloqueados TEXT[] NOT NULL DEFAULT '{}',
  sincronizado_en   TIMESTAMPTZ,
  UNIQUE (fuente, external_id)
);

CREATE TABLE lugar_traduccion (
  lugar_id       BIGINT NOT NULL REFERENCES lugar (id) ON DELETE CASCADE,
  idioma         idioma NOT NULL,
  nombre         TEXT NOT NULL,
  descripcion    TEXT,
  horario        TEXT,
  precio         TEXT,
  accesibilidad  TEXT,
  mejor_epoca    TEXT,
  PRIMARY KEY (lugar_id, idioma)
);

CREATE TABLE rodaje (
  id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  obra_id    BIGINT NOT NULL REFERENCES obra (id) ON DELETE CASCADE,
  lugar_id   BIGINT NOT NULL REFERENCES lugar (id) ON DELETE CASCADE,
  es_spoiler BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE rodaje_traduccion (
  rodaje_id      BIGINT NOT NULL REFERENCES rodaje (id) ON DELETE CASCADE,
  idioma         idioma NOT NULL,
  nombre_ficcion TEXT,
  escena         TEXT,
  PRIMARY KEY (rodaje_id, idioma)
);

CREATE TABLE guia (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  lugar_id     BIGINT NOT NULL UNIQUE REFERENCES lugar (id) ON DELETE CASCADE,
  publicada_en TIMESTAMPTZ
);

-- La guía se parte en bloques para poder marcar cada uno como spoiler
CREATE TABLE guia_bloque (
  id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  guia_id    BIGINT NOT NULL REFERENCES guia (id) ON DELETE CASCADE,
  orden      SMALLINT NOT NULL,
  tipo       tipo_bloque NOT NULL,
  es_spoiler BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE (guia_id, orden) DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE guia_bloque_traduccion (
  bloque_id BIGINT NOT NULL REFERENCES guia_bloque (id) ON DELETE CASCADE,
  idioma    idioma NOT NULL,
  texto     TEXT NOT NULL,
  PRIMARY KEY (bloque_id, idioma)
);

CREATE TABLE imagen (
  id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  obra_id        BIGINT REFERENCES obra (id) ON DELETE CASCADE,
  lugar_id       BIGINT REFERENCES lugar (id) ON DELETE CASCADE,
  url            TEXT NOT NULL,
  autor          TEXT NOT NULL,
  licencia       TEXT NOT NULL,
  origen_url     TEXT,
  es_ilustracion BOOLEAN NOT NULL DEFAULT FALSE,
  CHECK (num_nonnulls(obra_id, lugar_id) = 1),
  CHECK (es_ilustracion OR origen_url IS NOT NULL)
);

CREATE TABLE imagen_traduccion (
  imagen_id         BIGINT NOT NULL REFERENCES imagen (id) ON DELETE CASCADE,
  idioma            idioma NOT NULL,
  texto_alternativo TEXT NOT NULL,
  PRIMARY KEY (imagen_id, idioma)
);

-- ---------------------------------------------------------------- Usuarios
CREATE TABLE usuario (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email         TEXT NOT NULL,
  contrasena    TEXT,          -- hash, nunca la contraseña
  google_id     TEXT UNIQUE,
  idioma        idioma NOT NULL DEFAULT 'es',
  sin_spoilers  BOOLEAN NOT NULL DEFAULT TRUE,
  rol           rol_usuario NOT NULL DEFAULT 'usuario',
  creado_en     TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (contrasena IS NOT NULL OR google_id IS NOT NULL)
);
CREATE UNIQUE INDEX usuario_email_unico ON usuario (lower(email));

CREATE TABLE refresh_token (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id  UUID NOT NULL REFERENCES usuario (id) ON DELETE CASCADE,
  token_hash  TEXT NOT NULL UNIQUE,
  caduca_en   TIMESTAMPTZ NOT NULL,
  revocado_en TIMESTAMPTZ
);

-- ---------------------------------------------------------------- Viajes
CREATE TABLE viaje (
  id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id    UUID REFERENCES usuario (id) ON DELETE CASCADE,  -- vacío: viaje predefinido
  slug          TEXT UNIQUE,                                     -- solo los predefinidos
  zona_id       BIGINT NOT NULL REFERENCES zona (id),
  obra_id       BIGINT REFERENCES obra (id) ON DELETE SET NULL,
  nombre        TEXT NOT NULL,
  estado        estado_viaje NOT NULL DEFAULT 'deseado',
  fecha_inicio  DATE,
  dias          SMALLINT NOT NULL CHECK (dias BETWEEN 1 AND 30),
  ritmo         SMALLINT NOT NULL DEFAULT 3 CHECK (ritmo BETWEEN 2 AND 4),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK ((usuario_id IS NULL) = (slug IS NOT NULL)),
  CHECK (estado = 'deseado' OR fecha_inicio IS NOT NULL)
);

CREATE TABLE parada (
  id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  viaje_id  BIGINT NOT NULL REFERENCES viaje (id) ON DELETE CASCADE,
  lugar_id  BIGINT NOT NULL REFERENCES lugar (id),
  dia       SMALLINT CHECK (dia >= 1),   -- vacío: «Por colocar»
  momento   momento_dia,
  orden     SMALLINT NOT NULL DEFAULT 0,
  fijada    BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE (viaje_id, lugar_id),
  CHECK ((dia IS NULL) = (momento IS NULL))
);

CREATE TABLE opcion_guardada (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  viaje_id    BIGINT NOT NULL REFERENCES viaje (id) ON DELETE CASCADE,
  tipo        tipo_opcion NOT NULL,
  nombre      TEXT NOT NULL,
  proveedor   TEXT NOT NULL,
  external_id TEXT,
  enlace      TEXT,
  posicion    GEOGRAPHY(Point, 4326),
  dia         SMALLINT CHECK (dia >= 1),
  momento     momento_dia,
  reservada   BOOLEAN NOT NULL DEFAULT FALSE,
  CHECK (tipo <> 'restaurante' OR (dia IS NOT NULL AND momento IN ('comida', 'cena')))
);

-- El pasaporte no se guarda: se calcula con los viajes hechos
CREATE VIEW pasaporte AS
SELECT v.usuario_id, p.lugar_id, MIN(v.fecha_inicio) AS primera_visita
FROM viaje v
JOIN parada p ON p.viaje_id = v.id
WHERE v.estado = 'hecho' AND v.usuario_id IS NOT NULL
GROUP BY v.usuario_id, p.lugar_id;

-- ---------------------------------------------------------------- Índices
CREATE INDEX lugar_posicion_idx  ON lugar USING GIST (posicion);
CREATE INDEX lugar_zona_idx      ON lugar (zona_id) WHERE recomendable;
CREATE INDEX rodaje_obra_idx     ON rodaje (obra_id, lugar_id);
CREATE INDEX rodaje_lugar_idx    ON rodaje (lugar_id);
CREATE INDEX viaje_usuario_idx   ON viaje (usuario_id, estado);
CREATE INDEX parada_viaje_idx    ON parada (viaje_id, dia, orden);
CREATE INDEX opcion_viaje_idx    ON opcion_guardada (viaje_id);
CREATE INDEX refresh_usuario_idx ON refresh_token (usuario_id);
