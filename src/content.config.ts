import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

const wiki = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/wiki' }),
  schema: z.object({
    title: z.string(),
    subtitle: z.string().optional(),
    section: z.enum(['foundations', 'index-theory', 'connections', 'people']),
    order: z.number().default(0),
  }),
});

const blog = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/blog' }),
  schema: z.object({
    title: z.string(),
    description: z.string(),
    date: z.coerce.date(),
    tags: z.array(z.string()).default([]),
  }),
});

const topics = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/topics' }),
  schema: z.object({
    title: z.string(),
    why: z.string(),
    status: z.enum(['active', 'queued', 'done']),
    links: z.array(z.object({ label: z.string(), href: z.string() })).default([]),
    added: z.coerce.date(),
  }),
});

export const collections = { wiki, blog, topics };
