import { TestBed } from '@angular/core/testing';
import { provideRouter } from '@angular/router';
import { App } from './app';

describe('App', () => {
  it('enseña la cabecera, el contenido y el pie', async () => {
    TestBed.configureTestingModule({ providers: [provideRouter([])] });
    const fixture = TestBed.createComponent(App);
    await fixture.whenStable();
    const pagina = fixture.nativeElement as HTMLElement;

    expect(pagina.querySelector('header nav')?.textContent).toContain('Obras');
    expect(pagina.querySelector('main')).toBeTruthy();
    expect(pagina.querySelector('footer')?.textContent).toContain('Privacidad');
  });
});
