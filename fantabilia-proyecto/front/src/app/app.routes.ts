import { Routes } from '@angular/router';

export const routes: Routes = [
  {
    path: 'guia-de-estilos',
    title: 'Guía de estilos · Fantabilia',
    loadComponent: () => import('./guia-de-estilos/guia-de-estilos').then((m) => m.GuiaDeEstilos),
  },
];
