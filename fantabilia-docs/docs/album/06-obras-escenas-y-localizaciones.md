# 06. Obras, escenas y localizaciones

**Fecha:** 28 dic 2026 · **Estado:** Vigente

## El problema

El documento inicial decía que el id de la película sería la clave foránea de las guías y los destinos. Pero una localización real aparece en varias producciones: Nueva Zelanda en El Señor de los Anillos y en El Hobbit, Dubrovnik en Juego de Tronos y en Star Wars. Y los lugares de ficción, como Winterfell, no existen.

## Las opciones

- Una clave foránea simple de obra a localización.
- Relación muchos a muchos entre obras y localizaciones.
- Añadir la escena como entidad intermedia, y separar el lugar ficticio del real.

## La decisión

Cuatro entidades enlazadas:

- **Obra:** película o serie.
- **Escena:** un momento o lugar de la obra, como «Callejón Diagon» o «El Muro». No se identifica por el número de episodio.
- **Localización ficticia:** el sitio como aparece en la historia, por ejemplo Winterfell.
- **Localización real:** el sitio donde se rodó, por ejemplo el Castillo de Ward o Doune.

Las escenas enlazan la obra con la localización ficticia y esta con la real. Una localización real puede servir a varias obras. La localización real guarda la información práctica: horarios, precio, accesibilidad, mejor época, acceso restringido o propiedad privada, y si el decorado ya se desmontó.

## Lo que cuesta

Es un modelo más complejo que una clave foránea y requiere el diagrama de datos. Además, las fuentes externas suelen dar la localización real, pero no la escena, así que esa parte habrá que curarla a mano.

---

[Anterior](05-renderizado-en-servidor.md) · [Índice](README.md) · [Siguiente](07-espanol-e-ingles.md)
