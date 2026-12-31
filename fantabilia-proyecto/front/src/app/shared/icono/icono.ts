import { Component, computed, input } from '@angular/core';

const CIRCULO = 'M12 3a9 9 0 1 0 0 18a9 9 0 0 0 0-18z';

/** Trazos de cada icono en una caja de 24 × 24. Para añadir uno, basta con otra línea. */
const TRAZOS = {
  aviso: 'M12 4L2.5 20h19z M12 10v4 M12 17h.01',
  bandera: 'M5 21V4h13l-3 4l3 4H5',
  calendario: 'M4 5h16v16H4z M4 10h16 M8 3v4 M16 3v4',
  candado: 'M6 11h12v9H6z M8.5 11V7.5a3.5 3.5 0 0 1 7 0V11',
  corazon: 'M12 20.5L4.2 12.7a5 5 0 0 1 7.1-7.1l.7.7l.7-.7a5 5 0 0 1 7.1 7.1z',
  error: `${CIRCULO} M9.5 9.5l5 5 M14.5 9.5l-5 5`,
  flecha: 'M5 12h14 M13 6l6 6l-6 6',
  hecho: `${CIRCULO} M8.5 12l2.5 2.5l4.5-5`,
  info: `${CIRCULO} M12 11v5 M12 8h.01`,
  marca: 'M5 12.5l4.5 4.5L19 7.5',
  pelicula: 'M4 4h16v16H4z M8 4v16 M16 4v16 M4 9h4 M4 15h4 M16 9h4 M16 15h4',
};

export type NombreIcono = keyof typeof TRAZOS;

/** Icono decorativo, en proporción al texto que acompaña. los lectores de pantalla lo ignoran, así que siempre va junto a un texto. */
@Component({
  selector: 'fa-icono',
  host: { class: 'inline-block size-[1.25em] shrink-0', 'aria-hidden': 'true' },
  template: `
    <svg
      class="size-full"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      stroke-width="2"
      stroke-linecap="round"
      stroke-linejoin="round"
    >
      <path [attr.d]="trazo()" />
    </svg>
  `,
})
export class Icono {
  readonly nombre = input.required<NombreIcono>();

  protected readonly trazo = computed(() => TRAZOS[this.nombre()]);
}
