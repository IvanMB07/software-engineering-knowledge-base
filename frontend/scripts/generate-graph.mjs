// Genera public/data/graph.json a partir de la bóveda Markdown (Obsidian).
// Uso: npm run generate-graph            (bóveda = carpeta padre de frontend/)
//      VAULT=/ruta/a/la/boveda npm run generate-graph
//
// Principios:
// - La bóveda Markdown es la única fuente de verdad.
// - Solo se crean relaciones explícitas: [[wikilinks]] escritos en las notas.
//   No se inventan relaciones semánticas.
// - Un MOC agrupa las notas que enlaza; esa pertenencia sirve para el clustering visual.

import fs from 'node:fs';
import path from 'node:path';
import matter from 'front-matter';

const VAULT_ROOT = path.resolve(process.env.VAULT || '../');
const OUTPUT_DIR = path.resolve('./public/data');
const OUTPUT_FILE = path.join(OUTPUT_DIR, 'graph.json');

const EXCLUDED_DIRS = new Set(['frontend', 'node_modules', 'docs', '.git', '.obsidian', '.trash']);

// Configuración editable: graph.config.json (junto a este script, en la carpeta frontend/)
const CONFIG_FILE = path.resolve('./graph.config.json');
const CONFIG = fs.existsSync(CONFIG_FILE)
  ? JSON.parse(fs.readFileSync(CONFIG_FILE, 'utf-8'))
  : {};
const cfgList = (k) => new Set(CONFIG[k] || []);
const EXCLUDE_IDS = cfgList('exclude');
const EXCLUDE_PATHS = CONFIG.excludePaths || [];
const HUB_IDS = cfgList('hub');
const SOURCE_PATHS = CONFIG.sourcePaths || ['03-fuentes/'];
const META_PATHS = CONFIG.metaPaths || [];

/** Rol de una nota en el grafo. Se decide aquí, no en el frontend. */
function roleOf(id, relPath, type, isMOC) {
  if (EXCLUDE_IDS.has(id) || EXCLUDE_PATHS.some((p) => relPath.startsWith(p))) return 'excluded';
  if (HUB_IDS.has(id)) return 'hub';
  if (SOURCE_PATHS.some((p) => relPath.startsWith(p)) || type === 'source') return 'source';
  if (META_PATHS.some((p) => relPath.startsWith(p))) return 'meta';
  if (isMOC) return 'moc';
  return 'note';
}
const WIKILINK = /\[\[([^\]\n|#]+)(?:#[^\]\n|]*)?(?:\|[^\]\n]*)?\]\]/g;

const TYPE_LABELS = {
  map: 'Mapa', concept: 'Concepto', principle: 'Principio', pattern: 'Patrón',
  practice: 'Práctica', methodology: 'Metodología', architecture: 'Arquitectura',
  technology: 'Tecnología', tool: 'Herramienta', standard: 'Estándar', source: 'Fuente',
  procedure: 'Procedimiento', configuration: 'Configuración', decision: 'Decisión',
  'case-study': 'Caso de estudio', unknown: 'Sin tipo',
};

const norm = (s) => s.normalize('NFC').trim().toLowerCase();

function slugify(text) {
  return text.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-').replace(/(^-|-$)/g, '') || 'nota';
}

function walk(dir, out = []) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.name.startsWith('.') || EXCLUDED_DIRS.has(entry.name)) continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) walk(full, out);
    else if (entry.name.endsWith('.md')) out.push(full);
  }
  return out;
}

function firstHeading(body, fallback) {
  const m = body.match(/^#\s+(.+)$/m);
  return m ? m[1].trim() : fallback;
}

function main() {
  const files = walk(VAULT_ROOT);
  console.log(`Vault: ${VAULT_ROOT} · ${files.length} archivos Markdown`);

  // 1) Nodos
  const nodes = [];
  const byKey = new Map();   // clave normalizada (nombre de archivo, título, alias) -> id
  const usedIds = new Set();
  const excludedKeys = new Set();

  for (const file of files) {
    const raw = fs.readFileSync(file, 'utf-8');
    const { attributes, body } = matter(raw);
    const base = path.basename(file, '.md');
    if (base.includes('{{')) continue; // plantillas de Obsidian, no son notas
    const title = firstHeading(body, base);
    let id = slugify(base);
    for (let i = 2; usedIds.has(id); i++) id = `${slugify(base)}-${i}`;
    usedIds.add(id);

    const type = typeof attributes.tipo === 'string' ? attributes.tipo : 'unknown';
    const aliases = Array.isArray(attributes.aliases) ? attributes.aliases : [];
    const ambitos = Array.isArray(attributes.ambitos) ? attributes.ambitos : [];
    const isMOC = type === 'map' || /^MOC\b/i.test(base);
    const relPath = path.relative(VAULT_ROOT, file).split(path.sep).join('/');
    const role = roleOf(id, relPath, type, isMOC);

    // Las notas excluidas no entran en el grafo ni en la búsqueda; sus enlaces tampoco.
    if (role === 'excluded') {
      excludedKeys.add(norm(base));
      excludedKeys.add(norm(title));
      continue;
    }

    nodes.push({
      id,
      title,
      role,
      file: base,
      path: relPath,
      type,
      typeLabel: TYPE_LABELS[type] || type,
      ambitos,
      estado: attributes.estado || 'draft',
      isMOC,
      content: body.trim(),
      aliases,
      links: [],
    });

    for (const key of [base, title, ...aliases]) {
      const k = norm(String(key));
      if (!byKey.has(k)) byKey.set(k, id);
    }
  }

  const byId = new Map(nodes.map((n) => [n.id, n]));

  // 2) Enlaces explícitos (solo entre notas que están en el grafo)
  const unresolved = new Map();
  const edgeSet = new Set();
  const edges = [];
  for (const node of nodes) {
    for (const m of node.content.matchAll(WIKILINK)) {
      const target = norm(m[1].split('/').pop());
      const targetId = byKey.get(target);
      if (!targetId) {
        if (!excludedKeys.has(target)) unresolved.set(m[1].trim(), (unresolved.get(m[1].trim()) || 0) + 1);
        continue;
      }
      if (targetId === node.id) continue;
      const key = `${node.id}>${targetId}`;
      if (edgeSet.has(key)) continue;
      edgeSet.add(key);
      edges.push({ source: node.id, target: targetId });
      node.links.push(targetId);
    }
  }

  // 3) Grados
  const degree = new Map();
  for (const e of edges) {
    degree.set(e.source, (degree.get(e.source) || 0) + 1);
    degree.set(e.target, (degree.get(e.target) || 0) + 1);
  }
  for (const n of nodes) n.degree = degree.get(n.id) || 0;

  // 4) Clusters automáticos: cada nota pertenece al primer MOC que la enlaza (por número de enlaces).
  //    Si ningún MOC la enlaza, usa su primer ámbito. Los mapas centrales (hub) no reparten pertenencias.
  const mocs = nodes
    .filter((n) => n.role === 'moc')
    .sort((x, y) => y.links.length - x.links.length || x.id.localeCompare(y.id));
  for (const n of nodes) n.cluster = null;
  for (const moc of mocs) {
    for (const t of moc.links) {
      const target = byId.get(t);
      if (target.role === 'hub' || target.role === 'moc' || target.cluster) continue;
      target.cluster = moc.id;
    }
  }
  for (const n of nodes) {
    if (!n.cluster && n.role !== 'hub' && n.role !== 'moc' && n.ambitos.length) n.cluster = `ambito:${n.ambitos[0]}`;
  }

  // Orden estable por título: añadir o quitar notas no cambia la posición de los demás clusters.
  const clusters = mocs
    .map((m) => ({ id: m.id, title: m.title }))
    .sort((x, y) => x.title.localeCompare(y.title, 'es'));
  const hubs = nodes.filter((n) => n.role === 'hub').map((n) => n.id);

  const roleCounts = {};
  for (const n of nodes) roleCounts[n.role] = (roleCounts[n.role] || 0) + 1;

  const output = {
    nodes,
    edges,
    clusters,
    metadata: {
      generatedAt: new Date().toISOString(),
      nodeCount: nodes.length,
      edgeCount: edges.length,
      mocCount: mocs.length,
      hubs,
      roleCounts,
      types: [...new Set(nodes.map((n) => n.type))].sort(),
      unresolvedLinks: [...unresolved.entries()].map(([name, count]) => ({ name, count })),
    },
  };

  fs.mkdirSync(OUTPUT_DIR, { recursive: true });
  fs.writeFileSync(OUTPUT_FILE, JSON.stringify(output));
  console.log(`Nodos: ${nodes.length} · Enlaces: ${edges.length} · MOCs: ${mocs.length}`);
  console.log('Por rol:', JSON.stringify(roleCounts));
  console.log(`Enlaces sin destino: ${unresolved.size}`);
  console.log(`Escrito: ${OUTPUT_FILE}`);
}

main();
