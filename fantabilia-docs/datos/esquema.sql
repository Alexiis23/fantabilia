-- Fantabilia · esquema de la base de datos (borrador)
-- PostgreSQL con PostGIS. Explicación en README.md
--
-- Los textos en dos idiomas van en una columna «textos» de cada tabla:
--   {"es": {"nombre": "Torre Minčeta", "descripcion": "…"}, "en": {"nombre": "Minčeta Tower"}}
-- El español es obligatorio. Si falta el inglés, se enseña el español.

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pg_trgm;   -- buscar por parte del nombre

-- ---------------------------------------------------------------- Tipos
CREATE TYPE idioma        AS ENUM ('es', 'en');
CREATE TYPE tipo_obra     AS ENUM ('pelicula', 'serie');
CREATE TYPE acceso_lugar  AS ENUM ('libre', 'restringido', 'propiedad_privada', 'plato');
CREATE TYPE tipo_bloque   AS ENUM ('historia', 'curiosidad', 'consejo', 'respeto');
CREATE TYPE estado_viaje  AS ENUM ('deseado', 'planeado', 'hecho');
CREATE TYPE momento_dia   AS ENUM ('manana', 'comida', 'tarde', 'cena', 'noche');
CREATE TYPE tipo_opcion   AS ENUM ('vuelo', 'alojamiento', 'restaurante');
CREATE TYPE rol_usuario   AS ENUM ('usuario', 'administrador');
CREATE TYPE tipo_token    AS ENUM ('sesion', 'recuperacion');
CREATE TYPE version_imagen AS ENUM ('dia', 'noche');

-- Devuelve un texto en el idioma pedido y, si falta, en español
CREATE FUNCTION texto(textos JSONB, idioma TEXT, campo TEXT) RETURNS TEXT
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN COALESCE(textos -> idioma ->> campo, textos -> 'es' ->> campo);

-- ---------------------------------------------------------------- Catálogo
CREATE TABLE zona (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug        TEXT NOT NULL UNIQUE,
  pais        CHAR(2) NOT NULL,
  centro      GEOGRAPHY(Point, 4326) NOT NULL,
  aeropuerto_iata    CHAR(3),                    -- el más cercano, para buscar vuelos
  aeropuerto_nombre  TEXT,
  -- textos: nombre
  textos            JSONB NOT NULL CHECK (COALESCE(textos #>> '{es,nombre}', '') <> ''),
  -- 1 = enero … 12 = diciembre. Vacío: sin datos todavía
  meses_recomendados SMALLINT[] NOT NULL DEFAULT '{}'
    CHECK (meses_recomendados <@ ARRAY[1,2,3,4,5,6,7,8,9,10,11,12]::SMALLINT[])
);

CREATE TABLE obra (
  id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  tipo              tipo_obra NOT NULL,
  -- textos: titulo, sinopsis
  textos            JSONB NOT NULL CHECK (COALESCE(textos #>> '{es,titulo}', '') <> ''),
  anio              SMALLINT,
  fuente            TEXT NOT NULL DEFAULT 'manual',
  external_id       TEXT,
  campos_bloqueados TEXT[] NOT NULL DEFAULT '{}',
  sincronizado_en   TIMESTAMPTZ,
  UNIQUE (fuente, external_id)
);

CREATE TABLE lugar (
  id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  zona_id           BIGINT NOT NULL REFERENCES zona (id),
  posicion          GEOGRAPHY(Point, 4326) NOT NULL,
  -- textos: nombre, descripcion, horario, precio, accesibilidad, mejor_epoca
  textos            JSONB NOT NULL CHECK (COALESCE(textos #>> '{es,nombre}', '') <> ''),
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

CREATE TABLE rodaje (
  id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  obra_id    BIGINT NOT NULL REFERENCES obra (id) ON DELETE CASCADE,
  lugar_id   BIGINT NOT NULL REFERENCES lugar (id) ON DELETE CASCADE,
  es_spoiler BOOLEAN NOT NULL DEFAULT FALSE,
  textos     JSONB NOT NULL DEFAULT '{}',       -- nombre_ficcion, escena; vacío hasta completarlo
  fuente     TEXT NOT NULL DEFAULT 'manual',
  fuente_url TEXT,                              -- dónde se comprobó
  revisado   BOOLEAN NOT NULL DEFAULT FALSE,    -- la web solo enseña los revisados
  CHECK (NOT revisado OR COALESCE(textos #>> '{es,nombre_ficcion}', '') <> '')
);

CREATE TABLE guia (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  zona_id      BIGINT NOT NULL UNIQUE REFERENCES zona (id) ON DELETE CASCADE,
  publicada_en TIMESTAMPTZ
);

-- La guía se parte en bloques para poder marcar cada uno como spoiler
CREATE TABLE guia_bloque (
  id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  guia_id    BIGINT NOT NULL REFERENCES guia (id) ON DELETE CASCADE,
  lugar_id   BIGINT REFERENCES lugar (id) ON DELETE SET NULL,  -- si habla de un lugar concreto
  orden      SMALLINT NOT NULL,
  tipo       tipo_bloque NOT NULL,
  -- textos: texto
  textos            JSONB NOT NULL CHECK (COALESCE(textos #>> '{es,texto}', '') <> ''),
  es_spoiler BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE (guia_id, orden) DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE imagen (
  id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  obra_id        BIGINT REFERENCES obra (id) ON DELETE CASCADE,
  lugar_id       BIGINT REFERENCES lugar (id) ON DELETE CASCADE,
  zona_id        BIGINT REFERENCES zona (id) ON DELETE CASCADE,
  url            TEXT NOT NULL,
  -- textos: alternativo
  textos            JSONB NOT NULL CHECK (COALESCE(textos #>> '{es,alternativo}', '') <> ''),
  autor          TEXT NOT NULL,
  licencia       TEXT NOT NULL,
  origen_url     TEXT,
  es_ilustracion BOOLEAN NOT NULL DEFAULT FALSE,
  version        version_imagen NOT NULL DEFAULT 'dia',
  capa           SMALLINT CHECK (capa BETWEEN 1 AND 3),  -- 1 fondo, 2 medio, 3 frente; vacío: imagen entera
  UNIQUE NULLS NOT DISTINCT (obra_id, lugar_id, zona_id, version, capa, url),
  CHECK (num_nonnulls(obra_id, lugar_id, zona_id) = 1),
  CHECK (es_ilustracion OR origen_url IS NOT NULL)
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

-- Sesiones y enlaces para cambiar la contraseña. Se guarda el hash, nunca el token
CREATE TABLE token (
  token_hash  TEXT PRIMARY KEY,
  usuario_id  UUID NOT NULL REFERENCES usuario (id) ON DELETE CASCADE,
  tipo        tipo_token NOT NULL,
  caduca_en   TIMESTAMPTZ NOT NULL,
  anulado_en  TIMESTAMPTZ              -- usado o cerrado
);

-- ---------------------------------------------------------------- Viajes
CREATE TABLE viaje (
  id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id    UUID REFERENCES usuario (id) ON DELETE CASCADE,  -- vacío: viaje predefinido
  slug          TEXT UNIQUE,                                     -- solo los predefinidos
  zona_id       BIGINT NOT NULL REFERENCES zona (id),
  obra_id       BIGINT REFERENCES obra (id) ON DELETE SET NULL,
  nombre        TEXT NOT NULL,
  nombre_en     TEXT,                                            -- solo los predefinidos
  estado        estado_viaje NOT NULL DEFAULT 'deseado',
  fecha_inicio  DATE,
  ritmo         SMALLINT NOT NULL DEFAULT 3 CHECK (ritmo BETWEEN 2 AND 4),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK ((usuario_id IS NULL) = (slug IS NOT NULL)),
  CHECK (estado = 'deseado' OR fecha_inicio IS NOT NULL)
);

-- Una fila por día. El título es opcional: «Las murallas»
CREATE TABLE viaje_dia (
  viaje_id  BIGINT NOT NULL REFERENCES viaje (id) ON DELETE CASCADE,
  dia       SMALLINT NOT NULL CHECK (dia BETWEEN 1 AND 30),
  titulo    TEXT,
  titulo_en TEXT,                 -- solo en los viajes predefinidos
  PRIMARY KEY (viaje_id, dia)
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
  FOREIGN KEY (viaje_id, dia) REFERENCES viaje_dia (viaje_id, dia),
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
CREATE INDEX zona_meses_idx      ON zona USING GIN (meses_recomendados);
CREATE INDEX lugar_zona_idx      ON lugar (zona_id) WHERE recomendable;
CREATE INDEX rodaje_obra_idx     ON rodaje (obra_id, lugar_id);
CREATE INDEX rodaje_lugar_idx    ON rodaje (lugar_id);
CREATE INDEX viaje_usuario_idx   ON viaje (usuario_id, estado);
CREATE INDEX parada_viaje_idx    ON parada (viaje_id, dia, orden);
CREATE INDEX opcion_viaje_idx    ON opcion_guardada (viaje_id);
CREATE INDEX token_usuario_idx   ON token (usuario_id, tipo);
CREATE INDEX obra_titulo_idx     ON obra USING GIN ((textos #>> '{es,titulo}') gin_trgm_ops);
CREATE INDEX lugar_nombre_idx    ON lugar USING GIN ((textos #>> '{es,nombre}') gin_trgm_ops);
