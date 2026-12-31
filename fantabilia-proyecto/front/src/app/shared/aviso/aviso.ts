import { Component, computed, input } from '@angular/core';
import { Icono, NombreIcono } from '../icono/icono';

const TIPOS = {
  info: { icono: 'info', clases: 'border-ciruela bg-ciruela-tinte text-ciruela' },
  exito: { icono: 'hecho', clases: 'border-exito bg-exito-fondo text-exito' },
  atencion: { icono: 'aviso', clases: 'border-aviso bg-aviso-fondo text-aviso' },
  error: { icono: 'error', clases: 'border-error bg-error-fondo text-error' },
} satisfies Record<string, { icono: NombreIcono; clases: string }>;

export type TipoAviso = keyof typeof TIPOS;

/**
 * Mensaje destacado con icono, título y texto.
 * Si aparece después de una acción, añade `role="status"` (o `role="alert"` si es un error).
 */
@Component({
  selector: 'fa-aviso',
  imports: [Icono],
  host: {
    '[class]': '"flex items-start gap-3 rounded-aviso border px-4 py-3 " + estilo().clases',
  },
  template: `
    <fa-icono class="mt-0.5" [nombre]="estilo().icono" />
    <p>
      <strong class="font-semibold">{{ titulo() }}</strong>&ngsp;<ng-content />
    </p>
  `,
})
export class Aviso {
  readonly tipo = input<TipoAviso>('info');
  readonly titulo = input.required<string>();

  protected readonly estilo = computed(() => TIPOS[this.tipo()]);
}
