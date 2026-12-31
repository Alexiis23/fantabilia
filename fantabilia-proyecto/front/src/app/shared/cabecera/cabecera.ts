import { Component } from '@angular/core';
import { RouterLink, RouterLinkActive } from '@angular/router';
import { Boton } from '../boton/boton';

/** Cabecera de todas las páginas: marca, menú principal y acceso a la cuenta. */
@Component({
  selector: 'fa-cabecera',
  imports: [Boton, RouterLink, RouterLinkActive],
  templateUrl: './cabecera.html',
})
export class Cabecera {
  protected readonly menu = [
    { texto: 'Obras', ruta: '/obras' },
    { texto: 'Guías', ruta: '/guias' },
    { texto: 'Viajes', ruta: '/viajes' },
    { texto: 'Planificador', ruta: '/planificador' },
    { texto: 'Mis viajes', ruta: '/mis-viajes' },
  ];
}
