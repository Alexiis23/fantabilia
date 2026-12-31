import { Component } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { Cabecera } from './shared/cabecera/cabecera';
import { Pie } from './shared/pie/pie';

@Component({
  imports: [Cabecera, Pie, RouterOutlet],
  selector: 'fa-root',
  templateUrl: './app.html',
})
export class App {}
