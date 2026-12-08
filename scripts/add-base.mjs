// Prefixes root-relative URLs in dist/**/*.html with the deployment base path.
// Activated only when BASE_PREFIX is set (the deploy workflow); a plain
// `npm run build` leaves dist/ untouched so local preview still works at /.
//
// The GitHub Pages project URL is https://caiodnh.github.io/von-neumann-algebras
// so the whole site must live under that path prefix. Hand-written URLs
// (templates and markdown) are all root-relative ("/wiki/..."), so rewriting
// href="  and src=" prefixes covers everything — including links that Astro
// would never rewrite on its own.
import { readdirSync, readFileSync, statSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const BASE = '/von-neumann-algebras';

if (!process.env.BASE_PREFIX) {
  console.log('add-base: BASE_PREFIX not set — leaving dist/ as-is.');
  process.exit(0);
}

const walk = (dir, acc = []) => {
  for (const entry of readdirSync(dir)) {
    const path = join(dir, entry);
    if (statSync(path).isDirectory()) walk(path, acc);
    else if (path.endsWith('.html')) acc.push(path);
  }
  return acc;
};

const files = walk('dist');
const attr = (name) => new RegExp(`${name}="(/(?!/)[^"]*)"`, 'g');
const rewrites = ['href', 'src', 'poster'].map(attr);

let count = 0;
for (const file of files) {
  let html = readFileSync(file, 'utf8');
  for (const re of rewrites) {
    html = html.replace(re, (m, url) => {
      count += 1;
      return `${re.source.split('=')[0]}="${BASE}${url}"`;
    });
  }
  writeFileSync(file, html);
}

console.log(`add-base: prefixed ${count} URLs with ${BASE} across ${files.length} HTML files.`);
