import { Directive, inject } from '@angular/core';
import { Campo } from './campo';

/** Aspecto y accesibilidad de un control. Siempre va dentro de un `<fa-campo>`. */
@Directive({
  selector: 'input[faControl], select[faControl], textarea[faControl]',
  host: {
    class:
      'min-h-12 w-full rounded-campo border-2 border-borde-campo bg-white px-3.5 py-2 ' +
      'placeholder:text-tinta-suave focus-visible:border-ciruela aria-invalid:border-error ' +
      'disabled:border-linea disabled:bg-superficie disabled:text-desactivado',
    '[id]': 'campo.para()',
    '[attr.aria-describedby]': 'campo.idMensaje()',
    '[attr.aria-invalid]': 'campo.error() ? true : null',
  },
})
export class Control {
  protected readonly campo = inject(Campo);
}
