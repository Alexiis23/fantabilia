# 22. El planificador y su mapa

**Fecha:** 29 dic 2026 · **Estado:** Vigente

## El problema

La [decisión 17](17-propuestas-del-planificador.md) dejaba una combinación sin confirmar, y el planificador era la única pantalla sin el estilo de revista de la [19](19-obras-y-guias.md). Además, el mapa eran puntos sobre un fondo: no ayudaba a orientarse.

## Las opciones

- **Mapa pequeño a un lado,** solo con puntos.
- **Mapa a todo el ancho,** con la geografía real y las paradas encima.
- **Mapa como pantalla completa,** con el plan en un panel flotante.

## La decisión

**Una pantalla de entrada y una de trabajo, con el mapa a todo el ancho.**

- **Empezar:** las preguntas se convierten en una frase que se completa. «Quiero pisar Juego de Tronos en Dubrovnik durante 3 días, a ritmo equilibrado».
- **Tu ruta:** el mapa del día arriba y, debajo, mañana, comida, tarde y cena junto a las sugerencias. Al final, «El viaje entero».
- **El mapa** enseña calles, costa y edificios, las paradas numeradas y los metros entre ellas. Se acerca, se aleja, se arrastra y propone el siguiente sitio.
- **«En la vida real» y «En la historia»** cambian los nombres, la ilustración y los colores del mapa: de día y de noche.
- **En móvil,** la ruta y los sitios para añadir van en dos pestañas.

La lógica sigue siendo la de la [decisión 18](18-como-sugiere-la-ruta.md). Los colores del mapa están en el [UI Kit](../diseno/ui-kit/README.md#8-mapa) y las pantallas, en [pantallas elegidas](../diseno/wireframes/pantallas.md#planificador).

No se elige la pantalla completa porque en móvil el mapa taparía el plan. No se llegó a dibujar.

## Lo que cuesta

- MapLibre necesita teselas vectoriales y dos estilos propios, día y noche. Falta elegir el [proveedor](../datos/fuentes.md#lo-que-se-pregunta-en-el-momento).
- Las murallas y otros contornos destacados son una capa propia que hay que dibujar destino a destino.
- El mapa se carga solo en el navegador, y todo lo que hace tiene que poder hacerse también desde la lista.
- La cita «© colaboradores de OpenStreetMap» va siempre visible.
- Los lugares sin ilustración llevan una letra sobre color. Falta decidir si se dibujan o se usan fotos libres.

---

[Anterior](21-panel-legales-y-404.md) · [Índice](README.md) · [Siguiente](23-solo-tailwind.md)
