#!/usr/bin/env node
// Upload an event's photos and clips to ImageKit under /events/<slug>/,
// keeping each file's name so the markdown can reference fixed URLs:
//   https://ik.imagekit.io/carolinafirstandonly/events/<slug>/<file>
//
// Re-running overwrites files with the same name.
//
// Env (reads either naming):
//   IMAGEKIT_PRIVATE_KEY   (required)
//
// Usage:
//   node --env-file=apps/web/.env.local scripts/import-event-media.mjs <slug> <dir>
//   e.g. node --env-file=apps/web/.env.local scripts/import-event-media.mjs gunhammer-2026 ~/Downloads/gunhammer-2026/media

import fs from 'node:fs';
import path from 'node:path';
import { Buffer } from 'node:buffer';

const PRIVATE_KEY = process.env.IMAGEKIT_PRIVATE_KEY;
if (!PRIVATE_KEY) {
  console.error('Missing IMAGEKIT_PRIVATE_KEY');
  process.exit(1);
}

const [slug, dir] = process.argv.slice(2);
if (!slug || !/^[a-z0-9-]+$/.test(slug) || !dir) {
  console.error('Usage: import-event-media.mjs <slug> <dir>');
  process.exit(1);
}

const TYPES = {
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.png': 'image/png',
  '.webp': 'image/webp',
  '.mp4': 'video/mp4',
};

const FOLDER = `/events/${slug}/`;
const UPLOAD_URL = 'https://upload.imagekit.io/api/v1/files/upload';
const authHeader = 'Basic ' + Buffer.from(PRIVATE_KEY + ':').toString('base64');

const files = fs
  .readdirSync(dir)
  .filter((f) => TYPES[path.extname(f).toLowerCase()])
  .sort();

if (files.length === 0) {
  console.error(`No .jpg/.png/.webp/.mp4 files in ${dir}`);
  process.exit(1);
}

let failed = 0;
for (const fileName of files) {
  const type = TYPES[path.extname(fileName).toLowerCase()];
  const form = new FormData();
  form.append('file', new Blob([fs.readFileSync(path.join(dir, fileName))], { type }), fileName);
  form.append('fileName', fileName);
  form.append('folder', FOLDER);
  form.append('useUniqueFileName', 'false');
  form.append('overwriteFile', 'true');

  const res = await fetch(UPLOAD_URL, {
    method: 'POST',
    headers: { Authorization: authHeader },
    body: form,
  });
  const text = await res.text();
  if (!res.ok) {
    failed++;
    console.error(`✗ ${fileName} [${res.status}]: ${text}`);
    continue;
  }
  console.log(`✓ ${fileName} → ${JSON.parse(text).url}`);
}

process.exit(failed ? 1 : 0);
