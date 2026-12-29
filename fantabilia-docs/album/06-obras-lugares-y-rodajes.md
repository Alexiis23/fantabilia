# 06. Obras, lugares y rodajes

**Fecha:** 28 dic 2026 · **Estado:** Vigente, salvo de dónde cuelgan las guías y los textos, que cambia en la [24](24-trece-tablas.md)

## El problema

Una misma localización real aparece en varias producciones: Nueva Zelanda en El Señor de los Anillos y en El Hobbit, o Dubrovnik en Juego de Tronos y en Star Wars. A la vez, una obra se rueda en muchos lugares. El modelo de datos tiene que reflejar esa relación muchos a muchos y poder alimentarse de fuentes externas sin escribirlo todo a mano.

## Las opciones

- **Cadena completa:** Obra → Escena → Localización ficticia → Localización real. Representa cada capa, pero necesita dos entidades que las fuentes externas no aportan.
- **Modelo mínimo:** solo Obra y Lugar, con las escenas escritas dentro del texto de la guía. Es el más sencillo, pero no permite filtrar por escena.
- **Modelo simplificado:** Obra, Lugar y una tabla de enlace, Rodaje, que guarda la escena como un dato.

## La decisión

Modelo simplificado, con tres entidades de contenido:

- **Obra:** película o serie, con su identificador de TMDB.
- **Lugar:** el sitio real, con coordenadas (PostGIS) y su información práctica: horarios, precio, accesibilidad, mejor época, acceso restringido o propiedad privada, y si el decorado ya no existe.
- **Rodaje:** une una obra con un lugar. Guarda el nombre dentro de la historia («Desembarco del Rey»), la escena («El Muro») y si la información revela la trama. Una obra y un lugar pueden tener varios rodajes.

```
Obra ──< Rodaje >── Lugar ──< Guía
                      └─────< Parada >── Viaje
```

Las guías cuelgan del Lugar y no de la obra: un destino como Dubrovnik tiene una única guía donde aparecen todas las producciones rodadas allí, y al filtrar por una serie solo se muestran sus rodajes. Los viajes, tanto los predefinidos como los de cada usuario, son listas ordenadas de paradas, y cada parada apunta a un Lugar. El pasaporte reúne los lugares de los viajes en estado «hecho».

Los textos de Obra, Lugar, Rodaje y Guía se guardan en tablas de traducción, con una fila por idioma ([decisión 07](07-espanol-e-ingles.md)).

**Carga de datos.** Obras y lugares se importan de TMDB y Wikidata. Cada relación entre ambos entra como un rodaje sin escena, que se completa después desde el panel de administración ([decisión 12](12-datos-sincronizados-y-editados.md)).

## Lo que cuesta

- El nombre ficticio se repite como texto en cada rodaje, así que no existe una entidad compartida para «Winterfell» y no se pueden consultar todos sus lugares de rodaje de forma directa.
- Las escenas de interior, rodadas en un plató, se guardan como lugares con acceso restringido, porque no son un destino de viaje.
- Si el proyecto crece, separar la escena en su propia entidad sería una migración acotada: bastaría con extraerla de Rodaje.

---

[Anterior](05-renderizado-en-servidor.md) · [Índice](README.md) · [Siguiente](07-espanol-e-ingles.md)
