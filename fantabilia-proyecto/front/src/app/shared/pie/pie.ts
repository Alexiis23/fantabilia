import { Component } from '@angular/core';
import { RouterLink } from '@angular/router';

/** Pie de todas las páginas, con los enlaces legales. */
@Component({
  selector: 'fa-pie',
  imports: [RouterLink],
  templateUrl: './pie.html',
})
export class Pie {
  protected readonly legales = [
    { texto: 'Aviso legal', ruta: '/legal/aviso' },
    { texto: 'Privacidad', ruta: '/legal/privacidad' },
    { texto: 'Cookies', ruta: '/legal/cookies' },
    { texto: 'Créditos de imágenes', ruta: '/legal/creditos' },
  ];
}
