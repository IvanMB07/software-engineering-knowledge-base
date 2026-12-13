import * as d3 from 'd3';
import { marked } from 'marked';
import DOMPurify from 'dompurify';

// ============================================================
// Tipos y colores
// Paleta de "galaxia": tonos luminosos sobre fondo oscuro, sin dos tipos
// demasiado parecidos. Los MOCs son los soles (dorado).
// ============================================================
const TYPE = {
  map:          { label: 'Mapa',          color: '#ffd166' },
  concept:      { label: 'Concepto',      color: '#7aa2ff' },
  principle:    { label: 'Principio',     color: '#b59cff' },
  pattern:      { label: 'Patrón',        color: '#ff83d6' },
  practice:     { label: 'Práctica',      color: '#4ade9a' },
  methodology:  { label: 'Metodología',   color: '#ff9d5c' },
  architecture: { label: 'Arquitectura',  color: '#8fa0ff' },
  technology:   { label: 'Tecnología',    color: '#2dd4bf' },
  tool:         { label: 'Herramienta',   color: '#c6e36b' },
  standard:     { label: 'Estándar',      color: '#ff6b6b' },
  source:       { label: 'Fuente',        color: '#7d8799' },
  procedure:    { label: 'Procedimiento', color: '#d08cff' },
  configuration:{ label: 'Configuración', color: '#f2e27a' },
  decision:     { label: 'Decisión',      color: '#ff8fa3' },
  'case-study': { label: 'Caso de estudio', color: '#67e8f9' },
  unknown:      { label: 'Sin tipo',      color: '#9ca3af' },
};
const STATUS = { inbox: 'Inbox', draft: 'Borrador', validated: 'Validada', deprecated: 'Obsoleta' };

const colorOf = (t) => (TYPE[t] || TYPE.unknown).color;
const labelOf = (t) => (TYPE[t] || TYPE.unknown).label;
const norm = (s) => String(s).normalize('NFC').trim().toLowerCase();
const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const nf = (n) => n.toLocaleString('es-ES');
const isMobile = () => window.matchMedia('(max-width: 899px)').matches;

// Roles de las notas (los asigna graph.config.json al generar graph.json):
//   hub    · mapa central, siempre visible
//   moc    · mapas temáticos (soles), siempre visibles
//   note   · notas de conocimiento, siempre visibles
//   source · fuentes bibliográficas: ocultas por defecto, con interruptor
//   meta   · notas de gobierno del proyecto: ocultas por defecto, con interruptor
const ROLE_LABELS = { source: 'Fuentes', meta: 'Gobierno' };
const DEFAULT_ROLES = ['hub', 'moc', 'note'];

// Paneles: el grafo y la nota se ocultan o muestran desde la barra superior (G / N).
// Siempre queda al menos uno visible y el estado se recuerda entre visitas.
const PANEL_KEY = 'sekb-panels';

function loadPanels() {
  try {
    const p = JSON.parse(localStorage.getItem(PANEL_KEY) || '{}');
    return { graph: p.graph !== false, reader: p.reader !== false };
  } catch {
    return { graph: true, reader: true };
  }
}

const panels = loadPanels();

function savePanels() {
  try { localStorage.setItem(PANEL_KEY, JSON.stringify(panels)); } catch { /* sin almacenamiento */ }
}

function applyPanels() {
  if (!els) return;
  els.app.dataset.graph = panels.graph ? 'on' : 'off';
  els.app.dataset.reader = panels.reader ? 'on' : 'off';
  els.toggleGraph.setAttribute('aria-pressed', String(panels.graph));
  els.toggleReader.setAttribute('aria-pressed', String(panels.reader));
  // En móvil la nota es una hoja: solo sube si hay una nota abierta y el panel está visible.
  els.reader.classList.toggle('sheet-open', panels.reader && !!S.selected && isMobile());
  resizeCanvas();
}

function setPanel(name, on) {
  const other = name === 'graph' ? 'reader' : 'graph';
  if (!on && !panels[other]) return; // no se ocultan los dos a la vez
  panels[name] = on;
  savePanels();
  applyPanels();
}

function togglePanel(name) {
  setPanel(name, !panels[name]);
}

function toggleGraph() { togglePanel('graph'); }
function toggleReader() { togglePanel('reader'); }

// ============================================================
// Estado
// ============================================================
const S = {
  nodes: [],
  byId: new Map(),
  lookup: new Map(),        // nombre normalizado (archivo, título, alias) -> id
  edgeIds: [],              // [{source:id, target:id}] tal cual viene del JSON
  nbr: new Map(),           // id -> Set de vecinos (incluido él mismo)
  outgoing: new Map(),
  incoming: new Map(),
  anchors: new Map(),       // clave de cluster -> {x, y, hue, rad}
  clusterSet: new Set(),
  visibleNodes: [],
  linkObjs: [],
  roleOn: new Set(['hub', 'moc', 'note']),
  roleOn: new Set(['hub', 'moc', 'note']), // roles visibles (ver DEFAULT_ROLES)
  typeOn: null,             // Set de tipos activos; null = todos
  scope: '',
  mocOnly: false,
  selected: null,
  hover: null,
  searchSet: null,
  searchIdx: -1,
  searchResults: [],
  history: [],
  hIndex: -1,
  t: d3.zoomIdentity,
  w: 0, h: 0, dpr: 1,
  stars: [],
  ctx: null,
  canvas: null,
  sim: null,
  zoom: null,
  drag: null,
  raf: 0,
  fitted: false,
  sprites: new Map(),
  pointer: null,            // posición del puntero sobre el lienzo (o null)
};

// Elements — initialized in init() after DOM ready
let els = null;

// ============================================================
// Markdown: los [[wikilinks]] se convierten en enlaces internos
// ============================================================
function resolveName(name) {
  return S.lookup.get(norm(name.split('/').pop())) || null;
}

const wikilinkExtension = {
  name: 'wikilink',
  level: 'inline',
  start(src) {
    const i = src.indexOf('[[');
    return i < 0 ? undefined : i;
  },
  tokenizer(src) {
    // Soporta: [[nombre]], [[nombre|texto]], [[#anchor]], [[nombre#anchor]], [[#anchor|texto]]
    const m = /^\[\[([^\]\n|]+?(?:#[^\]\n|]+)?)?(?:\|([^\]\n]+))?\]\]/.exec(src);
    if (m) {
      const target = (m[1] || '').trim();
      const text = (m[2] || m[1] || '').trim();
      return { type: 'wikilink', raw: m[0], target, text };
    }
    return undefined;
  },
  renderer(token) {
    const id = resolveName(token.target);
    if (id) return `<a href="#${esc(id)}" class="wikilink" data-id="${esc(id)}">${esc(token.text)}</a>`;
    return `<span class="wikilink missing" title="Nota no encontrada en la bóveda">${esc(token.text)}</span>`;
  },
};
marked.use({
  gfm: true,
  breaks: false,
  extensions: [wikilinkExtension],
  renderer: {
    // Las tablas anchas se desplazan dentro de su bloque en lugar de salirse del panel
    table(header, body) {
      return `<div class="table-wrap"><table><thead>${header}</thead><tbody>${body}</tbody></table></div>`;
    },
  },
});

// ============================================================
// Carga y preparación de datos
// ============================================================
async function loadGraph() {
  const res = await fetch('data/graph.json');
  if (!res.ok) throw new Error(`No se pudo cargar data/graph.json (HTTP ${res.status})`);
  return res.json();
}

function clusterKeyOf(n) {
  if (n.isMOC && S.clusterSet.has(n.id)) return n.id;
  return n.cluster || null;
}

function prepare(data) {
  S.nodes = data.nodes;
  S.clusterSet = new Set(data.clusters.map((c) => c.id));

  for (const n of S.nodes) {
    S.byId.set(n.id, n);
    for (const k of [n.file, n.title, ...(n.aliases || [])]) {
      const key = norm(k);
      if (!S.lookup.has(key)) S.lookup.set(key, n.id);
    }
    S.nbr.set(n.id, new Set([n.id]));
    S.outgoing.set(n.id, []);
    S.incoming.set(n.id, []);
  }

  for (const e of data.edges) {
    S.edgeIds.push(e);
    S.nbr.get(e.source).add(e.target);
    S.nbr.get(e.target).add(e.source);
    S.outgoing.get(e.source).push(e.target);
    S.incoming.get(e.target).push(e.source);
  }

  // Anclas: los MOCs ocupan un anillo exterior (un sol por cluster);
  // los ámbitos sin MOC ocupan un anillo interior. El mapa central (hub) va al centro.
  const hubs = new Set(data.metadata.hubs || []);
  const ambitoKeys = [...new Set(S.nodes.map((n) => n.cluster).filter((k) => k && !S.clusterSet.has(k)))].sort();
  const mocKeys = data.clusters.map((c) => c.id);
  const ring = (keys, radius, offset, sat) => keys.forEach((k, i) => {
    const a = offset + (2 * Math.PI * i) / keys.length;
    S.anchors.set(k, { x: radius * Math.cos(a), y: radius * Math.sin(a), hue: Math.round((i * 360) / keys.length), rad: sat });
  });
  ring(mocKeys, 380 + 14 * mocKeys.length, -Math.PI / 2, 230);
  ring(ambitoKeys, 170 + 6 * ambitoKeys.length, 0.3, 150);

  for (const n of S.nodes) {
    n.hub = hubs.has(n.id);
    n.degree = S.outgoing.get(n.id).length + S.incoming.get(n.id).length;
    n.color = colorOf(n.type);
    n.r = radiusOf(n);
    const anchor = S.anchors.get(clusterKeyOf(n));
    if (n.hub) { n.fx = 0; n.fy = 0; n.x = 0; n.y = 0; }
    else {
      n.x = (anchor?.x || 0) + (Math.random() - 0.5) * 80;
      n.y = (anchor?.y || 0) + (Math.random() - 0.5) * 80;
    }
  }
}

function radiusOf(n) {
  if (n.hub) return 16;
  if (n.isMOC) return 8 + Math.min(n.degree, 30) * 0.2;
  const base = n.type === 'source' ? 2 : 2.8;
  return base + Math.min(n.degree, 30) * 0.22;
}

function anchorOf(n) {
  if (n.hub) return { x: 0, y: 0 };
  return S.anchors.get(clusterKeyOf(n)) || { x: 0, y: 0 };
}

// ============================================================
// Simulación: clusters alrededor de sus MOCs, enlaces explícitos
// ============================================================
function initSimulation() {
  const sameCluster = (l) => clusterKeyOf(l.source) && clusterKeyOf(l.source) === clusterKeyOf(l.target);
  // El mapa central no tira de sus notas: solo se dibujan sus enlaces.
  const pulls = (l) => !l.source.hub && !l.target.hub;

  S.sim = d3.forceSimulation()
    .force('link', d3.forceLink().id((d) => d.id)
      .distance((l) => (sameCluster(l) ? 26 : 95))
      .strength((l) => (!pulls(l) ? 0 : sameCluster(l) ? 0.7 : 0.01)))
    .force('charge', d3.forceManyBody()
      .strength((n) => (n.isMOC ? -340 : -16))
      .distanceMax(240))
    .force('collide', d3.forceCollide().radius((n) => n.r + 2.5).strength(0.8))
    .force('anchorX', d3.forceX((n) => anchorOf(n).x).strength((n) => (n.hub ? 1 : n.isMOC ? 0.9 : clusterKeyOf(n) ? 0.12 : 0.01)))
    .force('anchorY', d3.forceY((n) => anchorOf(n).y).strength((n) => (n.hub ? 1 : n.isMOC ? 0.9 : clusterKeyOf(n) ? 0.12 : 0.01)))
    .alphaDecay(0.022)
    .velocityDecay(0.36)
    .on('tick', () => {
      // Encuadrar la galaxia mientras se asienta, sin esperar al final
      if (!S.fitted && S.sim.alpha() < 0.3 && S.visibleNodes.length) { S.fitted = true; fitView(false); }
      requestDraw();
    })
    .on('end', () => {
      if (!S.fitted) { S.fitted = true; fitView(false); }
    });
  S.sim.stop();
}

const visibleByRoleTypeMoc = (n) => S.roleOn.has(n.role)
  && (!S.typeOn || S.typeOn.has(n.type))
  && (!S.mocOnly || n.isMOC);

const passes = (n) => visibleByRoleTypeMoc(n)
  && (!S.scope || n.ambitos.includes(S.scope));

function applyFilters({ reheat = true } = {}) {
  populateScopes();
  S.visibleNodes = S.nodes.filter(passes);
  const vis = new Set(S.visibleNodes.map((n) => n.id));
  S.linkObjs = S.edgeIds
    .filter((e) => vis.has(e.source) && vis.has(e.target))
    .map((e) => ({ source: e.source, target: e.target }));

  S.sim.nodes(S.visibleNodes);
  S.sim.force('link').links(S.linkObjs);
  if (reheat) S.sim.alpha(0.5).restart();

  const roleChanged = S.roleOn.size !== DEFAULT_ROLES.length || DEFAULT_ROLES.some((r) => !S.roleOn.has(r));
  els.btnReset.hidden = !(S.typeOn || S.scope || S.mocOnly || roleChanged);
  renderLegend();
  updateStats();
  requestDraw();
}

function updateStats() {
  // Stats ocultos por diseño minimalista
  els.stats.textContent = '';
}

// ============================================================
// Canvas: fondo de estrellas, nebulosas, aristas curvas y nodos con halo
// ============================================================
function resizeCanvas() {
  const r = els.canvasWrap.getBoundingClientRect();
  if (!r.width || !r.height) return; // grafo oculto: se redimensiona al volver a mostrarlo
  S.w = r.width;
  S.h = r.height;
  S.dpr = Math.min(window.devicePixelRatio || 1, 2);
  els.canvas.width = Math.round(S.w * S.dpr);
  els.canvas.height = Math.round(S.h * S.dpr);
  const count = Math.min(520, Math.max(140, Math.round((S.w * S.h) / 1700)));
  S.stars = Array.from({ length: count }, () => ({
    x: Math.random() * S.w,
    y: Math.random() * S.h,
    r: Math.random() * 1.1 + 0.2,
    a: Math.random() * 0.55 + 0.15,
  }));
  requestDraw();
}

function spriteFor(color) {
  if (S.sprites.has(color)) return S.sprites.get(color);
  const c = document.createElement('canvas');
  c.width = c.height = 96;
  const g = c.getContext('2d');
  const grad = g.createRadialGradient(48, 48, 0, 48, 48, 48);
  grad.addColorStop(0, hexA(color, 0.55));
  grad.addColorStop(0.35, hexA(color, 0.18));
  grad.addColorStop(1, hexA(color, 0));
  g.fillStyle = grad;
  g.fillRect(0, 0, 96, 96);
  S.sprites.set(color, c);
  return c;
}

function hexA(hex, a) {
  const n = parseInt(hex.slice(1), 16);
  return `rgba(${(n >> 16) & 255},${(n >> 8) & 255},${n & 255},${a})`;
}

let rafId = 0;
function requestDraw() {
  if (!rafId) rafId = requestAnimationFrame(draw);
}

function currentFocus() {
  return S.hover || S.selected;
}

function alphaFor(n, focus) {
  if (focus) return S.nbr.get(focus)?.has(n.id) ? 1 : 0.12;
  if (S.searchSet) return S.searchSet.has(n.id) ? 1 : 0.12;
  return 1;
}

function draw() {
  rafId = 0;
  if (S.pointer && !S.drag) updateHover();
  if (!S.ctx) S.ctx = els.canvas.getContext('2d');
  const ctx = S.ctx;
  const { w, h, dpr, t } = S;
  const focus = currentFocus();
  const nbrs = focus ? S.nbr.get(focus) : null;

  // Fondo (espacio de pantalla)
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = '#fff';
  for (const s of S.stars) {
    ctx.globalAlpha = s.a;
    ctx.beginPath();
    ctx.arc(s.x, s.y, s.r, 0, Math.PI * 2);
    ctx.fill();
  }
  ctx.globalAlpha = 1;

  // Mundo
  ctx.setTransform(dpr * t.k, 0, 0, dpr * t.k, dpr * t.x, dpr * t.y);

  // Nebulosas por cluster
  ctx.globalCompositeOperation = 'lighter';
  for (const a of S.anchors.values()) {
    const g = ctx.createRadialGradient(a.x, a.y, 0, a.x, a.y, a.rad);
    g.addColorStop(0, `hsla(${a.hue},85%,62%,0.10)`);
    g.addColorStop(1, `hsla(${a.hue},85%,62%,0)`);
    ctx.fillStyle = g;
    ctx.beginPath();
    ctx.arc(a.x, a.y, a.rad, 0, Math.PI * 2);
    ctx.fill();
  }
  ctx.globalCompositeOperation = 'source-over';

  // Aristas (curvas suaves, resaltadas si tocan el foco)
  for (const l of S.linkObjs) {
    const s = l.source, tg = l.target;
    if (s.x == null || tg.x == null) continue;
    const hot = focus && (s.id === focus || tg.id === focus);
    const dim = focus ? !hot : !!S.searchSet && !(S.searchSet.has(s.id) && S.searchSet.has(tg.id));
    const dx = tg.x - s.x, dy = tg.y - s.y;
    const len = Math.hypot(dx, dy) || 1;
    const off = len * 0.07;
    const cx = (s.x + tg.x) / 2 - (dy / len) * off;
    const cy = (s.y + tg.y) / 2 + (dx / len) * off;
    ctx.beginPath();
    ctx.moveTo(s.x, s.y);
    ctx.quadraticCurveTo(cx, cy, tg.x, tg.y);
    ctx.strokeStyle = hot ? 'rgba(190,215,255,0.8)' : `rgba(150,172,230,${dim ? 0.035 : 0.15})`;
    ctx.lineWidth = (hot ? 1.4 : 0.7) / t.k;
    ctx.stroke();
  }

  // Nodos: halo + núcleo + brillo central
  for (const n of S.visibleNodes) {
    if (n.x == null) continue;
    const a = alphaFor(n, focus);
    ctx.globalAlpha = a;
    const haloR = n.r * (n.isMOC || n.hub ? 6 : 3.8);
    ctx.globalCompositeOperation = 'lighter';
    ctx.drawImage(spriteFor(n.color), n.x - haloR, n.y - haloR, haloR * 2, haloR * 2);
    ctx.globalCompositeOperation = 'source-over';

    ctx.beginPath();
    ctx.arc(n.x, n.y, n.r, 0, Math.PI * 2);
    ctx.fillStyle = n.color;
    ctx.fill();
    ctx.beginPath();
    ctx.arc(n.x, n.y, n.r * 0.42, 0, Math.PI * 2);
    ctx.fillStyle = 'rgba(255,255,255,0.9)';
    ctx.fill();

    if (n.isMOC || n.hub) {
      ctx.beginPath();
      ctx.arc(n.x, n.y, n.r + 3.5 / t.k, 0, Math.PI * 2);
      ctx.strokeStyle = hexA(n.color, 0.75);
      ctx.lineWidth = 1.2 / t.k;
      ctx.stroke();
    }
    if (n.id === S.selected) {
      ctx.beginPath();
      ctx.arc(n.x, n.y, n.r + 6 / t.k, 0, Math.PI * 2);
      ctx.strokeStyle = '#ffffff';
      ctx.lineWidth = 1.6 / t.k;
      ctx.stroke();
    }
  }
  ctx.globalAlpha = 1;

  // Etiquetas: SOLO nota seleccionada o bajo el ratón (hover)
  ctx.textBaseline = 'middle';
  ctx.lineJoin = 'round';
  for (const n of S.visibleNodes) {
    if (n.x == null) continue;
    const isSelected = n.id === S.selected;
    const isHover = n.id === S.hover;
    if (!isSelected && !isHover) continue;
    const size = 12 / t.k;
    ctx.font = `500 ${size}px "Space Grotesk", system-ui, sans-serif`;
    const raw = n.title;
    const text = raw.length > 48 ? raw.slice(0, 47) + '…' : raw;
    const x = n.x + n.r + 5 / t.k;
    ctx.lineWidth = 3.5 / t.k;
    ctx.strokeStyle = 'rgba(3,4,12,0.95)';
    ctx.strokeText(text, x, n.y);
    ctx.fillStyle = 'rgba(255,255,255,0.98)';
    ctx.fillText(text, x, n.y);
  }
  ctx.globalAlpha = 1;
}

// ============================================================
// Interacción: zoom, arrastre, hover y clic (todo en el canvas)
// ============================================================
function worldAt(sx, sy) {
  return [(sx - S.t.x) / S.t.k, (sy - S.t.y) / S.t.k];
}

function hitAt(sx, sy) {
  const [x, y] = worldAt(sx, sy);
  const pad = 7 / S.t.k;
  let best = null, bd = Infinity;
  for (const n of S.visibleNodes) {
    if (n.x == null) continue;
    const dx = n.x - x, dy = n.y - y;
    const d = dx * dx + dy * dy;
    const rr = n.r + pad;
    if (d < rr * rr && d < bd) { best = n; bd = d; }
  }
  return best;
}

function initInteraction() {
  const canvas = els.canvas;
  S.canvas = canvas;

  S.zoom = d3.zoom()
    .scaleExtent([0.25, 6])
    .filter((e) => {
      if (e.type === 'wheel') return true;
      if (e.type === 'dblclick') return false;
      if (e.type === 'touchstart') return true;
      if (e.button) return false;
      const [x, y] = d3.pointer(e, canvas);
      return !hitAt(x, y);
    })
    .on('zoom', (e) => { S.t = e.transform; requestDraw(); });
  d3.select(canvas).call(S.zoom).on('dblclick.zoom', null);

  canvas.addEventListener('pointerdown', (e) => {
    if (e.button !== 0) return;
    const [x, y] = d3.pointer(e, canvas);
    const n = hitAt(x, y);
    if (!n) return;
    S.drag = { node: n, sx: x, sy: y, moved: false };
    canvas.setPointerCapture(e.pointerId);
    if (!n.hub) { n.fx = n.x; n.fy = n.y; }
    S.sim.alphaTarget(0.25).restart();
  });

  canvas.addEventListener('pointermove', (e) => {
    const [x, y] = d3.pointer(e, canvas);
    S.pointer = { x, y, clientX: e.clientX, clientY: e.clientY };
    if (S.drag) {
      const d = S.drag;
      if (!d.moved && Math.hypot(x - d.sx, y - d.sy) > 4) d.moved = true;
      if (d.moved && !d.node.hub) {
        const [wx, wy] = worldAt(x, y);
        d.node.fx = wx; d.node.fy = wy;
      }
    }
    updateHover();
  });

  canvas.addEventListener('pointerup', () => {
    const d = S.drag;
    if (!d) return;
    S.drag = null;
    if (!d.node.hub) { d.node.fx = null; d.node.fy = null; }
    S.sim.alphaTarget(0);
    if (!d.moved) select(d.node.id);
    updateHover();
  });

  // El puntero sale del lienzo: se quita el resaltado y el globo
  canvas.addEventListener('pointerleave', () => { S.pointer = null; updateHover(); });
  canvas.addEventListener('pointercancel', () => { S.pointer = null; updateHover(); });

  // Doble clic en vacío: ajustar vista
  canvas.addEventListener('dblclick', (e) => {
    const [x, y] = d3.pointer(e, canvas);
    if (!hitAt(x, y)) fitView(true);
  });
}

// Hover: se recalcula con cada movimiento del puntero Y con cada fotograma,
// porque el grafo se mueve aunque el ratón esté quieto (así el globo nunca se queda colgado).
function updateHover() {
  const p = S.pointer;
  const n = p && !S.drag ? hitAt(p.x, p.y) : null;
  const id = n ? n.id : null;
  if (id !== S.hover) {
    S.hover = id;
    requestDraw();
  }
  els.canvas.style.cursor = S.drag ? 'grabbing' : n ? 'pointer' : 'grab';
}

// Vista
function panTo(n, { smooth = true } = {}) {
  const k = Math.max(S.t.k, 1.25);
  const yOff = isMobile() ? -S.h * 0.22 : 0;
  const tx = S.w / 2 - n.x * k;
  const ty = S.h / 2 - n.y * k + yOff;
  const target = d3.zoomIdentity.translate(tx, ty).scale(k);
  const sel = d3.select(S.canvas);
  if (smooth) sel.transition().duration(650).ease(d3.easeCubicInOut).call(S.zoom.transform, target);
  else sel.call(S.zoom.transform, target);
}

function fitView(animate = true) {
  const pts = S.visibleNodes.filter((n) => n.x != null);
  if (!pts.length) return;
  let minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
  for (const n of pts) {
    minX = Math.min(minX, n.x - n.r); maxX = Math.max(maxX, n.x + n.r);
    minY = Math.min(minY, n.y - n.r); maxY = Math.max(maxY, n.y + n.r);
  }
  const pad = isMobile() ? 24 : 60;
  const k = Math.min(2.2, Math.max(0.2, Math.min((S.w - 2 * pad) / (maxX - minX || 1), (S.h - 2 * pad) / (maxY - minY || 1))));
  const cx = (minX + maxX) / 2, cy = (minY + maxY) / 2;
  const target = d3.zoomIdentity.translate(S.w / 2 - cx * k, S.h / 2 - cy * k).scale(k);
  const sel = d3.select(S.canvas);
  if (animate) sel.transition().duration(600).call(S.zoom.transform, target);
  else sel.call(S.zoom.transform, target);
}

// ============================================================
// Lector: nota, navegación y enlaces (salientes y entrantes)
// ============================================================
function select(id, { push = true, pan = true } = {}) {
  const n = S.byId.get(id);
  if (!n) return;

  // Si la nota está oculta por su rol o por un filtro, se activa su rol; si aún no encaja, se limpian filtros.
  if (!passes(n)) {
    S.roleOn.add(n.role);
    applyFilters({ reheat: false });
    if (!passes(n)) resetFilters(false);
  }

  if (push && S.selected !== id) {
    S.history = S.history.slice(0, S.hIndex + 1);
    S.history.push(id);
    S.hIndex = S.history.length - 1;
  }
  S.selected = id;
  renderReader(n);
  openReader();
  updateNav();
  if (pan) panTo(n);
  requestDraw();
}

function closeReader() {
  S.selected = null;
  els.reader.classList.add('empty');
  els.reader.classList.remove('sheet-open');
  requestDraw();
}

function openReader() {
  els.reader.classList.remove('empty');
  if (!panels.reader) setPanel('reader', true);
  if (isMobile() && panels.reader) els.reader.classList.add('sheet-open');
}

function updateNav() {
  els.rBack.disabled = S.hIndex <= 0;
}

function goBack() {
  if (S.hIndex <= 0) return;
  S.hIndex -= 1;
  select(S.history[S.hIndex], { push: false });
}

function relList(ids) {
  const unique = [...new Set(ids)];
  if (!unique.length) return '<li class="muted">Ninguna</li>';
  return unique.map((id) => {
    const m = S.byId.get(id);
    return `<li><button class="rel" data-id="${esc(id)}" style="--c:${m.color}">
      <span class="dot" aria-hidden="true"></span>
      <span class="rel-title">${esc(m.title)}</span>
      <small>${esc(m.typeLabel)}</small>
    </button></li>`;
  }).join('');
}

// Las notas de la bóveda usan etiquetas sueltas ("Problema", "Contexto"...) en lugar de
// encabezados. Una línea corta sola en su bloque, seguida de un párrafo, se muestra como subtítulo.
function promoteLabels(md) {
  const blocks = md.split(/\n{2,}/);
  const isLabel = (b) => {
    const t = b.trim();
    if (t.includes('\n')) return false;
    return t.length <= 48 && t.split(/\s+/).length <= 4 && /^\p{Lu}/u.test(t) && !/[.:;!?()\[\]|`*_#>]/.test(t);
  };
  const isParagraph = (b) => b && !/^(\s*([-*+]|\d+\.)\s|#|\||```|>|---)/.test(b.trim());
  return blocks.map((b, i) => (isLabel(b) && i + 1 < blocks.length && isParagraph(blocks[i + 1]) ? `### ${b.trim()}` : b.trim())).join('\n\n');
}

function renderReader(n) {
  els.rType.textContent = n.typeLabel;
  els.rType.style.setProperty('--c', n.color);
  els.rTitle.textContent = n.title;
  els.rStatus.textContent = STATUS[n.estado] || n.estado;
  els.rPath.textContent = n.path;
  els.rScopes.innerHTML = n.ambitos.length
    ? n.ambitos.map((a) => `<button class="chip" data-scope="${esc(a)}" title="Filtrar por ámbito">${esc(a)}</button>`).join('')
    : '<span class="muted">Sin ámbito</span>';

  // Quitar el H1 inicial: ya se muestra como título
  const body = promoteLabels(n.content.replace(/^\s*#\s+.+\n?/, ''));
  els.rBody.innerHTML = DOMPurify.sanitize(marked.parse(body));
  els.rBody.scrollTop = 0;

  const out = S.outgoing.get(n.id), inc = S.incoming.get(n.id);
  els.rOut.innerHTML = relList(out);
  els.rIn.innerHTML = relList(inc);
  els.rOutN.textContent = `(${new Set(out).size})`;
  els.rInN.textContent = `(${new Set(inc).size})`;
  els.reader.querySelector('.reader-content').scrollTop = 0;
}

function initReader() {
  els.reader.addEventListener('click', (e) => {
    const link = e.target.closest('[data-id]');
    if (link && S.byId.has(link.dataset.id)) {
      e.preventDefault();
      select(link.dataset.id);
      return;
    }
    const chip = e.target.closest('[data-scope]');
    if (chip) {
      setScope(chip.dataset.scope);
      return;
    }
    const a = e.target.closest('a[href^="#"]');
    if (a) e.preventDefault();
  });
  els.rBack.addEventListener('click', goBack);
  els.rClose.addEventListener('click', closeReader);
}

// ============================================================
// Leyenda, filtros y búsqueda
// ============================================================
function renderLegend() {
  const counts = new Map();
  for (const n of S.nodes) if (S.roleOn.has(n.role)) counts.set(n.type, (counts.get(n.type) || 0) + 1);
  const types = [...counts.keys()].sort((x, y) => counts.get(y) - counts.get(x) || labelOf(x).localeCompare(labelOf(y), 'es'));
  const active = (t) => !S.typeOn || S.typeOn.has(t);
  const typeItems = types.map((t) => `
    <button class="legend-item" data-type="${esc(t)}" aria-pressed="${active(t)}" style="--c:${colorOf(t)}">
      <span class="dot" aria-hidden="true"></span>
      <span>${esc(labelOf(t))}</span>
      <small>${counts.get(t)}</small>
    </button>`).join('');

  const roleCounts = new Map();
  for (const n of S.nodes) if (ROLE_LABELS[n.role]) roleCounts.set(n.role, (roleCounts.get(n.role) || 0) + 1);
  const roleItems = [...roleCounts.keys()].map((r) => `
    <button class="legend-item role" data-role="${r}" aria-pressed="${S.roleOn.has(r)}" style="--c:#9aa6c2">
      <span class="dot" aria-hidden="true"></span>
      <span>${esc(ROLE_LABELS[r])}</span>
      <small>${roleCounts.get(r)}</small>
    </button>`).join('');

  els.legendList.innerHTML = typeItems + (roleItems ? `<div class="legend-sep" aria-hidden="true"></div>${roleItems}` : '');
}

function toggleRole(r) {
  if (S.roleOn.has(r)) S.roleOn.delete(r); else S.roleOn.add(r);
  applyFilters();
}

function toggleType(t) {
  const all = new Set([...S.nodes.map((n) => n.type)]);
  const current = S.typeOn ? new Set(S.typeOn) : new Set(all);
  if (current.has(t)) current.delete(t); else current.add(t);
  S.typeOn = current.size === all.size ? null : current;
  applyFilters();
}

function setScope(scope) {
  S.scope = scope;
  els.filterScope.value = scope;
  applyFilters();
}

function resetFilters(reheat = true) {
  S.roleOn = new Set(DEFAULT_ROLES);
  S.typeOn = null;
  S.scope = '';
  S.mocOnly = false;
  els.filterScope.value = '';
  els.filterMoc.checked = false;
  applyFilters({ reheat });
}

// Ámbitos que se pueden elegir: solo los que tienen notas visibles con los filtros de rol, tipo y MOC
// activos (sin contar el propio ámbito). Cada número es el de notas que se verían al elegirlo.
function populateScopes() {
  const base = S.nodes.filter((n) => visibleByRoleTypeMoc(n));
  const counts = new Map();
  for (const n of base) for (const a of new Set(n.ambitos)) counts.set(a, (counts.get(a) || 0) + 1);

  // Si el ámbito elegido ya no tiene notas visibles, se quita la selección
  if (S.scope && !counts.has(S.scope)) S.scope = '';

  const scopes = [...counts.keys()].sort((x, y) => x.localeCompare(y, 'es'));
  const html = '<option value="">Todos los ámbitos</option>'
    + scopes.map((s) => `<option value="${esc(s)}">${esc(s)} (${counts.get(s)})</option>`).join('');
  // Solo se reconstruye si cambia, para no cerrar el desplegable mientras está abierto
  if (els.filterScope.dataset.sig !== html) {
    els.filterScope.dataset.sig = html;
    els.filterScope.innerHTML = html;
  }
  els.filterScope.value = S.scope;
}

function searchNodes(q) {
  const key = norm(q);
  return S.nodes
    .map((n) => {
      const t = norm(n.title);
      const names = [t, norm(n.file), ...(n.aliases || []).map(norm)];
      let score = -1;
      if (names.some((x) => x.startsWith(key))) score = 3;
      else if (names.some((x) => x.includes(key))) score = 2;
      else if (norm(n.ambitos.join(' ')).includes(key)) score = 1;
      if (score < 0) return null;
      return { n, score: score + (n.isMOC ? 0.5 : 0) + Math.min(n.degree, 20) / 100 };
    })
    .filter(Boolean)
    .sort((a, b) => b.score - a.score)
    .map((x) => x.n);
}

function renderSearch() {
  const q = els.search.value.trim();
  if (!q) {
    S.searchSet = null;
    S.searchResults = [];
    els.results.hidden = true;
    els.search.setAttribute('aria-expanded', 'false');
    requestDraw();
    return;
  }
  const all = searchNodes(q);
  S.searchResults = all.slice(0, 12);
  S.searchSet = q.length >= 2 ? new Set(all.map((n) => n.id)) : null;
  S.searchIdx = S.searchResults.length ? 0 : -1;
  els.results.innerHTML = S.searchResults.map((n, i) => `
    <li role="option" id="opt-${i}" data-id="${esc(n.id)}" aria-selected="${i === S.searchIdx}" class="${i === S.searchIdx ? 'active' : ''}" style="--c:${n.color}">
      <span class="dot" aria-hidden="true"></span>
      <span class="res-main"><span class="res-title">${esc(n.title)}</span><small>${esc(n.path)}</small></span>
    </li>`).join('') || '<li class="muted" role="option" aria-disabled="true">Sin resultados</li>';
  els.results.hidden = false;
  els.search.setAttribute('aria-expanded', 'true');
  requestDraw();
}

function moveSearch(delta) {
  if (!S.searchResults.length) return;
  S.searchIdx = (S.searchIdx + delta + S.searchResults.length) % S.searchResults.length;
  [...els.results.children].forEach((li, i) => {
    li.classList.toggle('active', i === S.searchIdx);
    li.setAttribute('aria-selected', String(i === S.searchIdx));
  });
  els.search.setAttribute('aria-activedescendant', `opt-${S.searchIdx}`);
}

function chooseSearch(id) {
  els.search.value = '';
  els.results.hidden = true;
  els.search.setAttribute('aria-expanded', 'false');
  S.searchSet = null;
  select(id);
}

function initSearch() {
  let timer;
  els.search.addEventListener('input', () => { clearTimeout(timer); timer = setTimeout(renderSearch, 120); });
  els.search.addEventListener('keydown', (e) => {
    if (e.key === 'ArrowDown') { e.preventDefault(); moveSearch(1); }
    else if (e.key === 'ArrowUp') { e.preventDefault(); moveSearch(-1); }
    else if (e.key === 'Enter') {
      e.preventDefault();
      const r = S.searchResults[S.searchIdx];
      if (r) chooseSearch(r.id);
    } else if (e.key === 'Escape') {
      els.search.value = '';
      renderSearch();
      els.search.blur();
    }
  });
  els.results.addEventListener('mousedown', (e) => {
    const li = e.target.closest('li[data-id]');
    if (li) { e.preventDefault(); chooseSearch(li.dataset.id); }
  });
  document.addEventListener('click', (e) => {
    if (!e.target.closest('.search')) { els.results.hidden = true; els.search.setAttribute('aria-expanded', 'false'); }
  });
}

// ============================================================
// Controles, redimensionado y atajos
// ============================================================
function initControls() {
  // Panel toggles
  if (els.toggleGraph) els.toggleGraph.addEventListener('click', toggleGraph);
  if (els.toggleReader) els.toggleReader.addEventListener('click', toggleReader);

  els.legendList.addEventListener('click', (e) => {
    const r = e.target.closest('[data-role]');
    if (r) { toggleRole(r.dataset.role); return; }
    const b = e.target.closest('[data-type]');
    if (b) toggleType(b.dataset.type);
  });
  els.legendToggle.addEventListener('click', () => {
    const open = els.legend.classList.toggle('collapsed') === false;
    els.legendToggle.setAttribute('aria-expanded', String(open));
  });
  els.filterScope.addEventListener('change', () => setScope(els.filterScope.value));
  els.filterMoc.addEventListener('change', () => { S.mocOnly = els.filterMoc.checked; applyFilters(); });
  els.btnReset.addEventListener('click', () => resetFilters());
  els.btnFit.addEventListener('click', () => fitView(true));
  els.btnCenter.addEventListener('click', () => {
    const n = S.selected && S.byId.get(S.selected);
    if (n) panTo(n); else fitView(true);
  });

  document.addEventListener('keydown', (e) => {
    const typing = /INPUT|SELECT|TEXTAREA/.test(e.target.tagName);
    if (e.altKey && e.key === 'ArrowLeft') { goBack(); return; }
    if (typing) return;
    if (e.key === '/') { e.preventDefault(); els.search.focus(); }
    else if (e.key === 'Escape') {
      if (S.selected) closeReader();
      else if (S.hover) { S.pointer = null; updateHover(); }
    }
    else if (e.key === 'f' || e.key === 'F') fitView(true);
    else if (e.key === 'c' || e.key === 'C') els.btnCenter.click();
    else if (e.key === 'm' || e.key === 'M') { els.filterMoc.checked = !els.filterMoc.checked; S.mocOnly = els.filterMoc.checked; applyFilters(); }
    else if (e.key === 'g' || e.key === 'G') toggleGraph();
    else if (e.key === 'n' || e.key === 'N') toggleReader();
  });

  // Redimensionado del lector (solo escritorio)
  const KEY = 'sekb-reader-w';
  const setW = (px) => {
    const max = window.innerWidth - 320;
    const v = Math.max(320, Math.min(max, px));
    els.app.style.setProperty('--reader-w', `${Math.round(v)}px`);
    return v;
  };
  try { const saved = parseFloat(localStorage.getItem(KEY)); if (saved) setW(saved); } catch { /* sin almacenamiento */ }

  els.resizer.addEventListener('pointerdown', (e) => {
    if (isMobile()) return;
    els.resizer.setPointerCapture(e.pointerId);
    els.resizer.classList.add('dragging');
    const move = (ev) => setW(window.innerWidth - ev.clientX);
    const up = () => {
      els.resizer.classList.remove('dragging');
      els.resizer.removeEventListener('pointermove', move);
      els.resizer.removeEventListener('pointerup', up);
      try { localStorage.setItem(KEY, String(els.reader.getBoundingClientRect().width)); } catch { /* ignorar */ }
    };
    els.resizer.addEventListener('pointermove', move);
    els.resizer.addEventListener('pointerup', up);
  });
  els.resizer.addEventListener('keydown', (e) => {
    const cur = els.reader.getBoundingClientRect().width;
    if (e.key === 'ArrowLeft') setW(cur + 40);
    if (e.key === 'ArrowRight') setW(cur - 40);
  });

  new ResizeObserver(() => resizeCanvas()).observe(els.canvasWrap);
}

// ============================================================
// Arranque
// ============================================================
async function init() {
  // Inicializar elementos DESPUÉS de que el DOM esté listo
  els = {
    canvasWrap: document.getElementById('canvas-wrap'),
    canvas: document.getElementById('canvas'),
      status: document.getElementById('status'),
    stats: document.getElementById('stats'),
    search: document.getElementById('search'),
    results: document.getElementById('results'),
    legend: document.getElementById('legend'),
    legendList: document.getElementById('legend-list'),
    legendToggle: document.getElementById('legend-toggle'),
    filterScope: document.getElementById('filter-scope'),
    filterMoc: document.getElementById('filter-moc'),
    btnReset: document.getElementById('btn-reset'),
    btnFit: document.getElementById('btn-fit'),
    btnCenter: document.getElementById('btn-center'),
    reader: document.getElementById('reader'),
    rBack: document.getElementById('r-back'),
    rClose: document.getElementById('r-close'),
    rType: document.getElementById('r-type'),
    rTitle: document.getElementById('r-title'),
    rStatus: document.getElementById('r-status'),
    rPath: document.getElementById('r-path'),
    rScopes: document.getElementById('r-scopes'),
    rBody: document.getElementById('r-body'),
    rOut: document.getElementById('r-out'),
    rIn: document.getElementById('r-in'),
    rOutN: document.getElementById('r-out-n'),
    rInN: document.getElementById('r-in-n'),
    resizer: document.getElementById('resizer'),
    app: document.getElementById('app'),
    toggleGraph: document.getElementById('toggle-graph'),
    toggleReader: document.getElementById('toggle-reader'),
  };

  if (isMobile()) {
    els.legend.classList.add('collapsed');
    els.legendToggle.setAttribute('aria-expanded', 'false');
  }
  applyPanels();
  initControls();
  initReader();
  initSearch();
  resizeCanvas();
  initInteraction();
  document.fonts?.ready.then(requestDraw);

  try {
    const data = await loadGraph();
    prepare(data);
    populateScopes();
    initSimulation();
    applyFilters({ reheat: false });
    S.sim.alpha(1).restart();
    els.status.textContent = 'Arrastra nodos · rueda para zoom · clic para abrir una nota · / para buscar · G/N paneles';
  } catch (err) {
    console.error(err);
    els.status.textContent = `Error: ${err.message}`;
    els.stats.textContent = '';
  }
}

init();
