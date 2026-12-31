import { Component, signal } from '@angular/core';
import { Aviso } from '../shared/aviso/aviso';
import { Boton } from '../shared/boton/boton';
import { Campo } from '../shared/campo/campo';
import { Control } from '../shared/campo/control';
import { Etiqueta } from '../shared/etiqueta/etiqueta';
import { Filtro } from '../shared/filtro/filtro';
import { Icono } from '../shared/icono/icono';
import { Interruptor } from '../shared/interruptor/interruptor';

/** Muestra todas las piezas de `shared` juntas. Es para quien programa, no para quien visita la web. */
@Component({
  selector: 'fa-guia-de-estilos',
  imports: [Aviso, Boton, Campo, Control, Etiqueta, Filtro, Icono, Interruptor],
  templateUrl: './guia-de-estilos.html',
})
export class GuiaDeEstilos {
  protected readonly series = signal(true);
  protected readonly peliculas = signal(false);
  protected readonly sinSpoilers = signal(true);

  /** Las clases van escritas enteras: Tailwind no encuentra las que se montan a trozos. */
  protected readonly colores = [
    { nombre: 'ciruela', clase: 'bg-ciruela' },
    { nombre: 'ciruela-osc', clase: 'bg-ciruela-osc' },
    { nombre: 'ciruela-tinte', clase: 'bg-ciruela-tinte' },
    { nombre: 'oro', clase: 'bg-oro' },
    { nombre: 'vino', clase: 'bg-vino' },
    { nombre: 'crema', clase: 'bg-crema' },
    { nombre: 'superficie', clase: 'bg-superficie' },
    { nombre: 'tinta', clase: 'bg-tinta' },
  ];
}
