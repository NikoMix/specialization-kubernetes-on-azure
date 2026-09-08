#!/usr/bin/env node
/*
 * check-external-links.mjs — resolve every external link in content/ and report
 * anything that 404s or silently redirects somewhere else.
 *
 * Microsoft Learn reorganises aggressively: in one audit cycle, four of the six
 * reference-architecture URLs this repository shipped had moved, 404'd or been
 * deleted outright, and every one of them still "worked" in the sense that the
 * build was green. Stale guidance links are an audit risk, not a cosmetic one.
 *
 * This is intentionally NOT part of the deploy workflow — it depends on the
 * public internet and on third-party uptime, so it belongs in a scheduled job
 * or a manual pre-audit check rather than in the path of every push.
 *
 * Usage:  node .github/scripts/check-external-links.mjs [contentDir]
 * Exit:   0 when every link resolves without a redirect, 1 otherwise.
 */

import { readdirSync, readFileSync } from 'node:fs';
import { join, relative, sep } from 'node:path';
import { execFile } from 'node:child_process';

const CONTENT_DIR = process.argv[2] ?? 'content';
const CONCURRENCY = 6;

// Hosts whose result cannot be read from a plain HTTP client:
//   portal.azure.com  a single-page app — every deep link is a `#` fragment the
//                     server never sees, so it always "redirects" to the root.
const SKIP_HOSTS = new Set(['portal.azure.com']);

// Several Microsoft and Red Hat marketing hosts reject a non-browser
// User-Agent with a connection reset, which reads as a broken link. Verified
// manually: partner.microsoft.com returns 200 to this UA and a transport error
// to "link-check/1.0".
const USER_AGENT =
  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36';

function walk(dir) {
  const out = [];
  for (const e of readdirSync(dir, { withFileTypes: true })) {
    const p = join(dir, e.name);
    if (e.isDirectory()) out.push(...walk(p));
    else if (e.name.endsWith('.md')) out.push(p);
  }
  return out;
}

const links = new Map(); // url -> Set(page)
for (const file of walk(CONTENT_DIR)) {
  const page = relative(CONTENT_DIR, file).split(sep).join('/');
  const md = readFileSync(file, 'utf8');
  for (const m of md.matchAll(/\]\((https?:\/\/[^)\s]+)\)/g)) {
    const url = m[1];
    if (SKIP_HOSTS.has(new URL(url).hostname)) continue;
    if (!links.has(url)) links.set(url, new Set());
    links.get(url).add(page);
  }
}

if (links.size === 0) {
  console.error('FAIL  no external links found — the probe cannot show a problem, so it cannot show its absence.');
  process.exit(1);
}

console.log(`Checking ${links.size} distinct external link(s) from ${CONTENT_DIR}/ …\n`);

async function check(url) {
  // `partner.microsoft.com` resets the connection for Node's fetch (undici) but
  // answers curl, so a transport failure alone is not evidence of a dead link.
  // Fall back to curl rather than reporting a link we simply could not reach.
  let status;
  let finalUrl;
  try {
    const res = await fetch(url, {
      redirect: 'follow',
      headers: { 'user-agent': USER_AGENT },
      signal: AbortSignal.timeout(60_000),
    });
    status = res.status;
    finalUrl = res.url;
  } catch {
    const viaCurl = await curlCheck(url);
    if (!viaCurl) return { url, status: 0, finalUrl: null, error: 'unreachable by both fetch and curl' };
    ({ status, finalUrl } = viaCurl);
  }

  // Learn appends the locale segment (/en-us/) on every request; that is not a
  // content move, so normalise it away before comparing.
  const norm = (u) => u.replace('/en-us/', '/').replace(/\/$/, '').split('?')[0].split('#')[0];

  // Soft 404: partner.microsoft.com serves HTTP 200 for a dead path and
  // redirects to /notfound. Verified with a deliberately invented path, which
  // also returned 200 — so status alone cannot be trusted on that host.
  const soft = /\/notfound(\?|$)/i.test(finalUrl ?? '');

  return { url, status, finalUrl, soft, moved: !soft && norm(finalUrl) !== norm(url) };
}

function curlCheck(url) {
  return new Promise((resolve) => {
    execFile(
      'curl',
      ['-s', '-o', process.platform === 'win32' ? 'NUL' : '/dev/null',
       '-w', '%{http_code}|%{url_effective}', '-L', '-A', USER_AGENT, '--max-time', '60', url],
      { timeout: 90_000 },
      (err, stdout) => {
        if (err || !stdout?.includes('|')) return resolve(null);
        const [code, effective] = stdout.trim().split('|');
        const status = Number(code);
        resolve(status > 0 ? { status, finalUrl: effective } : null);
      }
    );
  });
}

const queue = [...links.keys()];
const results = [];
await Promise.all(
  Array.from({ length: CONCURRENCY }, async () => {
    while (queue.length) results.push(await check(queue.shift()));
  })
);

const broken = results.filter((r) => r.status >= 400 || r.soft);
// A transport failure by BOTH fetch and curl means the network could not reach
// the host — partner.microsoft.com refuses GitHub-hosted runner IPs outright,
// while answering fine from a developer machine. "I could not reach it" is not
// evidence of a dead link, so these are reported loudly but do not fail the run.
// A genuinely dead page still returns a status code and lands in `broken`.
const unverifiable = results.filter((r) => r.status === 0);
const moved = results.filter((r) => !broken.includes(r) && !unverifiable.includes(r) && r.moved);
const ok = results.length - broken.length - moved.length - unverifiable.length;

for (const r of broken.sort((a, b) => a.url.localeCompare(b.url))) {
  console.error(`BROKEN  ${r.soft ? 'soft-404' : r.status}  ${r.url}`);
  if (r.soft) console.error(`          served 200 but landed on ${r.finalUrl}`);
  for (const p of links.get(r.url)) console.error(`          in ${p}`);
}
for (const r of moved.sort((a, b) => a.url.localeCompare(b.url))) {
  console.error(`MOVED   ${r.status}  ${r.url}`);
  console.error(`          -> ${r.finalUrl}`);
  for (const p of links.get(r.url)) console.error(`          in ${p}`);
}
for (const r of unverifiable.sort((a, b) => a.url.localeCompare(b.url))) {
  console.warn(`UNVERIFIABLE  ${r.url}`);
  console.warn(`          ${r.error} — check it by hand before the audit`);
  for (const p of links.get(r.url)) console.warn(`          in ${p}`);
}

console.log(
  `\n${ok} ok · ${moved.length} moved · ${broken.length} broken · ` +
    `${unverifiable.length} unverifiable · ${results.length} total`
);

if (unverifiable.length) {
  console.warn(
    `\n::warning::${unverifiable.length} link(s) could not be reached from this network and ` +
      `were NOT checked. This run does not prove they resolve.`
  );
}

if (broken.length || moved.length) {
  console.error('\nUpdate the links above. A redirect today is a 404 next quarter.');
  process.exit(1);
}
