// @ts-check
import { defineConfig } from 'astro/config';
import remarkMath from 'remark-math';
import rehypeKatex from 'rehype-katex';

// https://astro.build/config
// NOTE: the public deployment lives at https://caiodnh.github.io/von-neumann-algebras
// (a project page). Instead of Astro's `base` — which does not rewrite hand-written
// URLs — scripts/add-base.mjs prefixes root-relative URLs in dist/ when
// BASE_PREFIX is set (see .github/workflows/deploy.yml). Local dev/preview stay at /.
export default defineConfig({
  title: 'Von Neumann Algebras — A Study Atlas',
  markdown: {
    remarkPlugins: [remarkMath],
    rehypePlugins: [rehypeKatex],
    shikiConfig: {
      themes: {
        light: 'github-light',
        dark: 'github-dark',
      },
    },
  },
});
