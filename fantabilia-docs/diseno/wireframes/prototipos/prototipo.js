/* Fantabilia · motor mínimo de los prototipos (sin dependencias)
   Pinta la plantilla <template id="vista"> con lo que devuelve renderVals().
   Es solo para enseñar el diseño: en la web real esto lo hará Angular.

   {{ dato }}               muestra un valor          (Angular: {{ dato }})
   <sc-for list as>         repite un bloque          (Angular: @for)
   <sc-if value>            muestra u oculta          (Angular: @if)
   onClick="{{ accion }}"   responde a un evento      (Angular: (click))

   <x-table>, <x-tr>…       tabla con filas repetidas  (en Angular, <table> normal)

   Abre cualquier prototipo con ?wireframe=1 para verlo en blanco y negro. */
(function () {
  'use strict';
  var GRIS = { '#4E2A72': '#333333', '#3B1E58': '#444444', '#EDE4F3': '#E6E6E6', '#CDBFDB': '#CFCFCF', '#D9A441': '#BDBDBD', '#8B3A5A': '#555555',
    '#FBF6EE': '#FFFFFF', '#F1E7DD': '#F0F0F0', '#E0D2C6': '#D6D6D6', '#D9CBBF': '#C4C4C4', '#7A6A82': '#777777', '#2A1B33': '#111111', '#5C4A66': '#555555' };
  var bn = /[?&]wireframe=1/.test(location.search);
  function tono(s) { return bn ? s.replace(/#[0-9A-Fa-f]{6}/g, function (c) { return GRIS[c.toUpperCase()] || c; }) : s; }

  function leer(ruta, datos) {
    if (ruta === 'true') return true;
    if (ruta === 'false') return false;
    return ruta.split('.').reduce(function (v, k) { return v === null || v === undefined ? undefined : v[k]; }, datos);
  }
  var UNO = /^\{\{\s*([\w.$]+)\s*\}\}$/, TODOS = /\{\{\s*([\w.$]+)\s*\}\}/g;
  function valor(txt, datos) {
    var m = UNO.exec(txt.trim());
    return m ? leer(m[1], datos) : rellenar(txt, datos);
  }
  function rellenar(txt, datos) { return txt.replace(TODOS, function (_, r) { var v = leer(r, datos); return v === null || v === undefined ? '' : v; }); }

  function pintar(nodo, datos, destino) {
    if (nodo.nodeType === 3) {
      destino.appendChild(document.createTextNode(rellenar(nodo.data, datos)));
      return;
    }
    if (nodo.nodeType !== 1) return;
    var nombre = nodo.localName;
    if (nombre === 'sc-if') { if (valor(nodo.getAttribute('value'), datos)) hijos(nodo, datos, destino); return; }
    if (nombre === 'sc-for') {
      (valor(nodo.getAttribute('list'), datos) || []).forEach(function (x, i) {
        var d = Object.create(datos); d[nodo.getAttribute('as')] = x; d.$index = i; hijos(nodo, d, destino);
      });
      return;
    }
    var el = document.createElementNS(nodo.namespaceURI, nombre.replace(/^x-/, '')), luego = [];
    Array.prototype.forEach.call(nodo.attributes, function (a) {
      var v = a.value.indexOf('{{') < 0 ? a.value : valor(a.value, datos), n = a.name.toLowerCase();
      if (n.slice(0, 2) === 'on') { if (typeof v === 'function') el.addEventListener(n.slice(2), v); return; }
      if (n === 'ref') { if (v) v.current = el; return; }
      if (n === 'value' || n === 'checked') { luego.push([n, v]); return; }
      if (v === null || v === undefined) return;
      if (n === 'disabled') { if (v !== false) el.setAttribute(n, ''); return; }
      el.setAttribute(a.name, tono(String(v)));
    });
    hijos(nodo, datos, el);
    luego.forEach(function (p) { el[p[0]] = p[1]; });
    destino.appendChild(el);
  }
  function hijos(nodo, datos, destino) { Array.prototype.forEach.call(nodo.childNodes, function (h) { pintar(h, datos, destino); }); }

  function DCLogic() { this.props = {}; this.state = {}; }
  DCLogic.prototype.setState = function (cambio) {
    this.state = Object.assign({}, this.state, cambio);
    var yo = this;
    if (!yo.pendiente) { yo.pendiente = true; queueMicrotask(function () { yo.pendiente = false; yo.refrescar(); }); }
  };
  DCLogic.prototype.refrescar = function () {
    var raiz = document.getElementById('app'), nuevo = document.createDocumentFragment();
    // recuerda el foco y el desplazamiento para que no salten al repintar
    var antes = Array.prototype.slice.call(raiz.querySelectorAll('*')), foco = antes.indexOf(document.activeElement);
    var mov = antes.map(function (e, i) { return [i, e.scrollLeft, e.scrollTop, e.tagName]; }).filter(function (x) { return x[1] || x[2]; });
    hijos(document.getElementById('vista').content, this.renderVals(), nuevo);
    raiz.replaceChildren(nuevo);
    if (this.montado && this.componentDidUpdate) this.componentDidUpdate();
    this.montado = true;
    var ahora = raiz.querySelectorAll('*');
    mov.forEach(function (x) { var e = ahora[x[0]]; if (e && e.tagName === x[3]) { e.scrollLeft = x[1]; e.scrollTop = x[2]; } });
    if (foco >= 0 && ahora[foco] && ahora[foco].focus) ahora[foco].focus({ preventScroll: true });
  };
  window.DCLogic = DCLogic;
  window.arrancar = function (Clase) { var c = new Clase(); if (bn) { document.body.style.background = '#FFFFFF'; document.documentElement.classList.add('bn'); } c.refrescar(); if (c.componentDidMount) c.componentDidMount(); window.prototipo = c; };
})();
