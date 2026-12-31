import { Component, computed, input } from '@angular/core';
import { Icono, NombreIcono } from '../icono/icono';

/** Las claves son los valores de `estado_viaje` y `acceso_lugar` en la base de datos. */
const TIPOS = {
  // Estado del viaje
  deseado: { icono: 'corazon', clases: 'border-oro bg-oro text-tinta' },
  planeado: { icono: 'calendario', clases: 'border-ciruela bg-ciruela text-white' },
  hecho: { icono: 'bandera', clases: 'border-ciruela bg-superficie text-ciruela' },
  // Acceso al lugar
  libre: { icono: 'hecho', clases: 'border-exito bg-exito-fondo text-exito' },
  restringido: { icono: 'candado', clases: 'border-aviso bg-aviso-fondo text-aviso' },
  propiedad_privada: { icono: 'candado', clases: 'border-error bg-error-fondo text-error' },
  plato: { icono: 'pelicula', clases: 'border-borde-campo bg-superficie text-tinta' },
} satisfies Record<string, { icono: NombreIcono; clases: string }>;

export type TipoEtiqueta = keyof typeof TIPOS;

/** Etiqueta fija con el estado de un viaje o el acceso a un lugar. No se puede pulsar. */
@Component({
  selector: 'fa-etiqueta',
  imports: [Icono],
  host: {
    '[class]':
      '"inline-flex items-center gap-1.5 rounded-pildora border px-3 py-1 text-peque font-semibold " + estilo().clases',
  },
  template: `<fa-icono [nombre]="estilo().icono" /><ng-content />`,
})
export class Etiqueta {
  readonly tipo = input.required<TipoEtiqueta>();

  protected readonly estilo = computed(() => TIPOS[this.tipo()]);
}
