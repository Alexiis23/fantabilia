import { Component, computed, input } from '@angular/core';

const BASE =
  'inline-flex items-center justify-center gap-2.5 border-2 font-semibold transition-colors ' +
  'disabled:border-linea disabled:bg-superficie disabled:text-desactivado';

const PILDORA = 'rounded-pildora no-underline';

const TIPOS = {
  principal: `${PILDORA} border-transparent bg-ciruela text-white enabled:hover:bg-ciruela-osc [a]:hover:bg-ciruela-osc`,
  acento: `${PILDORA} border-transparent bg-oro text-tinta enabled:hover:bg-oro-hover [a]:hover:bg-oro-hover`,
  secundario: `${PILDORA} border-ciruela bg-white text-ciruela enabled:hover:bg-ciruela-tinte [a]:hover:bg-ciruela-tinte`,
  enlace:
    'rounded-campo border-transparent text-ciruela underline underline-offset-4 hover:decoration-3',
};

const TAMANOS = {
  compacto: 'min-h-11 px-5 text-peque',
  normal: 'min-h-12 px-7 text-cuerpo',
  grande: 'min-h-14 px-8 text-lead',
};

export type TipoBoton = keyof typeof TIPOS;
export type TamanoBoton = keyof typeof TAMANOS;

/**
 * Da aspecto de botón a un `<button>` o a un `<a>`, que conservan su comportamiento.
 * Solo un botón «principal» por pantalla.
 */
@Component({
  selector: 'button[faBoton], a[faBoton]',
  host: { '[class]': 'clases()' },
  template: '<ng-content />',
})
export class Boton {
  readonly tipo = input<TipoBoton>('principal');
  readonly tamano = input<TamanoBoton>('normal');

  protected readonly clases = computed(
    () => `${BASE} ${TIPOS[this.tipo()]} ${TAMANOS[this.tamano()]}`,
  );
}
