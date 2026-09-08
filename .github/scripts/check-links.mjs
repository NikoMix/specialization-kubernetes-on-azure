#!/usr/bin/env node
/*
 * check-links.mjs — assert every root-relative link in the rendered site carries
 * the baseURL sub-path.
 *
 * Why this exists: the site is published to a GitHub Pages *project* URL, so
 * baseURL carries a repository sub-path (e.g. /specialization-kubernetes-on-azure/).
 * The theme's link render hook resolves internal links through `.Page.GetPage`,
 * but when that lookup misses — which it does for a path written with a trailing
 * slash — it silently falls through and emits the raw destination. The build
 * stays green and the link 404s only in production.
 *
 * Note the HTML is minified, which strips quotes from attribute values, so the
 * probe must match `href=/x`, `href="/x"` and `href='/x'` alike. It asserts it
 * found links at all before reporting a pass, because an href probe that matches
 * nothing reports a perfectly clean site.
 *
 * Usage:  node .github/scripts/check-links.mjs [publicDir] [basePath]
 *         basePath defaults to the sub-path of `baseURL` in the built sitemap.
 * Exit:   0 when every root-relative href is under basePath, 1 otherwise.
 */

import { readdirSync, readFileSync } from 'node:fs';
import { join, relative, sep } from 'node:path';

const PUBLIC_DIR = process.argv[2] ?? 'public';

function walk(dir) {
  const out = [];
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    const p = join(dir, entry.name);
    if (entry.isDirectory()) out.push(...walk(p));
    else if (entry.name.endsWith('.html')) out.push(p);
  }
  return out;
}

/** Read the deployed base path out of the generated sitemap. */
function detectBasePath() {
  if (process.argv[3]) return process.argv[3];
  const sitemap = readFileSync(join(PUBLIC_DIR, 'sitemap.xml'), 'utf8');
  const locs = [...sitemap.matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => new URL(m[1]).pathname);
  if (locs.length === 0) throw new Error('sitemap.xml contains no <loc> entries');
  // The home page is the shortest path in the sitemap, and its path *is* the
  // base path. Taking the first <loc> instead would yield a deep page URL.
  return locs.reduce((a, b) => (b.length < a.length ? b : a));
}

const basePath = detectBasePath();
const files = walk(PUBLIC_DIR);
if (files.length === 0) {
  console.error(`FAIL  no HTML found under ${PUBLIC_DIR}/ — run the Hugo build first.`);
  process.exit(1);
}

const ATTR = /(?:href|src)=(?:"([^"]*)"|'([^']*)'|([^\s">]+))/g;
const offenders = new Map();
let total = 0;
let rooted = 0;

for (const file of files) {
  const html = readFileSync(file, 'utf8');
  for (const m of html.matchAll(ATTR)) {
    const url = m[1] ?? m[2] ?? m[3];
    total++;
    // Protocol-relative (//host/x) is external, not root-relative.
    if (!url.startsWith('/') || url.startsWith('//')) continue;
    rooted++;
    if (basePath !== '/' && !url.startsWith(basePath)) {
      const page = relative(PUBLIC_DIR, file).split(sep).join('/');
      if (!offenders.has(url)) offenders.set(url, new Set());
      offenders.get(url).add(page);
    }
  }
}

// An attribute probe that matches nothing reports a flawless site. Refuse to
// pass unless it demonstrably matched something.
if (total === 0) {
  console.error('FAIL  the href/src probe matched nothing — it cannot show a problem, so it cannot show its absence.');
  process.exit(1);
}

console.log(`Scanned ${files.length} page(s): ${total} href/src attribute(s), ${rooted} root-relative.`);
console.log(`Base path: ${basePath}`);

if (offenders.size) {
  console.error(`\n${offenders.size} link(s) bypass the base path and will 404 in production:\n`);
  for (const [url, pages] of [...offenders].sort()) {
    console.error(`  ${url}`);
    for (const p of [...pages].sort().slice(0, 5)) console.error(`      in ${p}`);
  }
  console.error('\nFix: write internal Markdown links as /docs/page (no trailing slash) so the');
  console.error('theme\'s link render hook can resolve them through .Page.GetPage.');
  process.exit(1);
}

console.log('\nEvery root-relative link carries the base path.');
