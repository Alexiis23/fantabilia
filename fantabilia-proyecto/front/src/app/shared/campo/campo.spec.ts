import { Component, signal } from '@angular/core';
import { TestBed } from '@angular/core/testing';
import { Campo } from './campo';
import { Control } from './control';

@Component({
  imports: [Campo, Control],
  template: `
    <fa-campo para="correo" etiqueta="Correo" ayuda="Ayuda" [error]="error()">
      <input faControl />
    </fa-campo>
  `,
})
class Prueba {
  readonly error = signal('');
}

describe('Campo', () => {
  it('enlaza el control con su etiqueta y con el mensaje de ayuda o de error', async () => {
    const fixture = TestBed.createComponent(Prueba);
    await fixture.whenStable();
    const campo = fixture.nativeElement as HTMLElement;
    const control = campo.querySelector('input')!;
    const mensaje = () => campo.querySelector('#' + control.getAttribute('aria-describedby'));

    expect(control.id).toBe(campo.querySelector('label')!.htmlFor);
    expect(mensaje()?.textContent).toContain('Ayuda');
    expect(control.hasAttribute('aria-invalid')).toBe(false);

    fixture.componentInstance.error.set('Correo no válido');
    await fixture.whenStable();

    expect(mensaje()?.textContent).toContain('Correo no válido');
    expect(control.getAttribute('aria-invalid')).toBe('true');
  });
});
