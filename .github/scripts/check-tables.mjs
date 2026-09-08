#!/usr/bin/env node
/*
 * check-tables.mjs — assert every Markdown table in content/ actually reached
 * the rendered HTML in public/.
 *
 * Why this exists: the previous Astro/Starlight build shipped control pages
 * whose evidence checklists did not render as tables. Almost every page in this
 * repo carries an evidence checklist, an evidence-status grid and a common-gaps
 * table, so a silent table regression is the single most damaging thing that can
 * happen to this site. The Hugo build is only trusted if this passes.
 *
 * The check is per page, not a site-wide total: a site-wide total can balance a
 * page that lost a table against a page that gained one.
 *
 * Usage:  node .github/scripts/check-tables.mjs [publicDir] [contentDir]
 * Exit:   0 when every page matches, 1 on any mismatch.
 */

import { readdirSync, readFileSync, statSync } from 'node:fs';
import { join, relative, sep } from 'node:path';

const PUBLIC_DIR = process.argv[2] ?? 'public';
const CONTENT_DIR = process.argv[3] ?? 'content';

function walk(dir, ext) {
  const out = [];
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    const p = join(dir, entry.name);
    if (entry.isDirectory()) out.push(...walk(p, ext));
    else if (entry.name.endsWith(ext)) out.push(p);
  }
  return out;
}

/**
 * Count GFM tables in a Markdown document.
 *
 * A table is identified by its delimiter row (`|---|---|`), which must contain
 * at least two pipes and at least one dash and nothing else but pipes, dashes,
 * colons and spaces. Fenced code blocks are skipped so a table *shown as an
 * example* is not counted as a table that must render.
 */
function countMarkdownTables(md) {
  const body = md.replace(/^\+\+\+\r?\n[\s\S]*?\r?\n\+\+\+\r?\n/, '');
  let count = 0;
  let inFence = false;
  let fence = '';

  const lines = body.split(/\r?\n/);
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const fenceMatch = line.match(/^\s{0,3}(`{3,}|~{3,})/);
    if (fenceMatch) {
      if (!inFence) { inFence = true; fence = fenceMatch[1][0]; }
      else if (fenceMatch[1][0] === fence) { inFence = false; }
      continue;
    }
    if (inFence) continue;

    const isDelimiter =
      /^\s{0,3}\|?[\s:|-]+$/.test(line) &&
      (line.match(/\|/g) || []).length >= 2 &&
      line.includes('-');
    // A delimiter row only forms a table when preceded by a header row that has
    // pipes — otherwise it is a horizontal rule or a stray line.
    const header = i > 0 ? lines[i - 1] : '';
    if (isDelimiter && (header.match(/\|/g) || []).length >= 2) count++;
  }
  return count;
}

function countHtmlTables(html) {
  // Chroma emits <table class="lntable"> for code blocks built with line
  // numbers; those are not content tables and must not inflate the count.
  const all = (html.match(/<table\b/g) || []).length;
  const chroma = (html.match(/<table\b[^>]*class="[^"]*lntable/g) || []).length;
  return all - chroma;
}

/** content/docs/foo.md -> public/docs/foo/index.html */
function outputPath(mdPath) {
  const rel = relative(CONTENT_DIR, mdPath).split(sep).join('/');
  const noExt = rel.replace(/\.md$/, '');
  const slug = noExt.replace(/(^|\/)_index$/, '');
  return join(PUBLIC_DIR, ...(slug ? slug.split('/') : []), 'index.html');
}

const rows = [];
let failures = 0;
let totalMd = 0;

for (const md of walk(CONTENT_DIR, '.md').sort()) {
  const source = readFileSync(md, 'utf8');
  const expected = countMarkdownTables(source);
  totalMd += expected;

  const out = outputPath(md);
  let actual = null;
  try {
    statSync(out);
    actual = countHtmlTables(readFileSync(out, 'utf8'));
  } catch {
    actual = null;
  }

  const page = relative(CONTENT_DIR, md).split(sep).join('/');
  if (actual === null) {
    if (expected > 0) {
      failures++;
      rows.push(`FAIL  ${page}: ${expected} table(s) in Markdown but ${out} was not rendered`);
    }
    continue;
  }
  if (actual !== expected) {
    failures++;
    rows.push(`FAIL  ${page}: ${expected} table(s) in Markdown, ${actual} <table> in HTML`);
  } else if (expected > 0) {
    rows.push(`ok    ${page}: ${expected}`);
  }
}

for (const r of rows) console.log(r);

// Guard the guard: if the content tree stops producing tables the comparison
// above passes vacuously, which would silently retire the check.
const MIN_EXPECTED_TABLES = 60;
if (totalMd < MIN_EXPECTED_TABLES) {
  console.error(
    `\nFAIL  only ${totalMd} Markdown table(s) found across ${CONTENT_DIR}/ ` +
      `(expected at least ${MIN_EXPECTED_TABLES}). Either the content moved or this ` +
      `check is no longer looking at the right tree.`
  );
  process.exit(1);
}

if (failures) {
  console.error(`\n${failures} page(s) did not render their tables. Total Markdown tables: ${totalMd}.`);
  process.exit(1);
}

console.log(`\nAll ${totalMd} Markdown table(s) rendered as HTML tables across ${rows.length} page(s).`);
