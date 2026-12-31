import { Component, model } from '@angular/core';

/** Ajuste que se enciende o se apaga: `<button faInterruptor [(activo)]="sinSpoilers">…</button>`. */
@Component({
  selector: 'button[faInterruptor]',
  host: {
    type: 'button',
    role: 'switch',
    class: 'group inline-flex min-h-11 items-center gap-3 rounded-campo text-left',
    '[attr.aria-checked]': 'activo()',
    '(click)': 'activo.set(!activo())',
  },
  template: `
    <span
      class="h-7 w-12 shrink-0 rounded-pildora bg-borde-campo p-0.75 transition-colors group-aria-checked:bg-ciruela"
    >
      <span
        class="block size-5.5 rounded-pildora bg-white transition-transform group-aria-checked:translate-x-5"
      ></span>
    </span>
    <span><ng-content /></span>
  `,
})
export class Interruptor {
  readonly activo = model(false);
}
