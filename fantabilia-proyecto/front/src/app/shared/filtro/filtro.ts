import { Component, model } from '@angular/core';
import { Icono } from '../icono/icono';

/** Filtro que se activa y se desactiva: `<button faFiltro [(activo)]="series">Series</button>`. */
@Component({
  selector: 'button[faFiltro]',
  imports: [Icono],
  host: {
    type: 'button',
    class:
      'inline-flex min-h-11 items-center gap-2 rounded-pildora border-2 border-borde-campo bg-white ' +
      'px-4.5 text-peque font-semibold transition-colors hover:bg-ciruela-tinte ' +
      'aria-pressed:border-ciruela aria-pressed:bg-ciruela aria-pressed:text-white',
    '[attr.aria-pressed]': 'activo()',
    '(click)': 'activo.set(!activo())',
  },
  template: `
    @if (activo()) {
      <fa-icono nombre="marca" />
    }
    <ng-content />
  `,
})
export class Filtro {
  readonly activo = model(false);
}
