import { Component, computed, input } from '@angular/core';
import { Icono } from '../icono/icono';

/**
 * Etiqueta, control y mensaje de un campo de formulario.
 *
 *     <fa-campo para="correo" etiqueta="Correo" ayuda="Solo para iniciar sesión.">
 *       <input faControl type="email" />
 *     </fa-campo>
 *
 * `faControl` enlaza el control con la etiqueta y el mensaje. Si hay error, sustituye a la ayuda.
 */
@Component({
  selector: 'fa-campo',
  imports: [Icono],
  host: { class: 'flex flex-col gap-1.5' },
  template: `
    <label class="text-peque font-semibold" [attr.for]="para()">{{ etiqueta() }}</label>
    <ng-content />
    @if (error()) {
      <p class="flex items-start gap-1.5 text-peque text-error" [id]="idMensaje()">
        <fa-icono class="mt-0.5" nombre="error" />{{ error() }}
      </p>
    } @else if (ayuda()) {
      <p class="text-peque text-tinta-suave" [id]="idMensaje()">{{ ayuda() }}</p>
    }
  `,
})
export class Campo {
  /** Identificador del control. No se puede repetir en la misma página. */
  readonly para = input.required<string>();
  readonly etiqueta = input.required<string>();
  readonly ayuda = input('');
  readonly error = input('');

  readonly idMensaje = computed(() =>
    this.error() || this.ayuda() ? `${this.para()}-mensaje` : null,
  );
}
