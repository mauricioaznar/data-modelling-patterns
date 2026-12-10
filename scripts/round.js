// Everything needed to pick a question round, without reading the trackers, logs or TODO.
//   npm run round                          gaps, oldest 4s, the pending round, used scenario names
//   npm run round -- used "Name" "Other"   has a scenario name been used before?
//   npm run round -- tables a b c          those tables' columns, for a round's key file
import { readFileSync, readdirSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const read = (p) => (existsSync(p) ? readFileSync(p, 'utf8') : '');
const list = (dir) => (existsSync(dir) ? readdirSync(dir).sort() : []);
const clip = (s, n) => (s.length > n ? `${s.slice(0, n - 1)}…` : s);
const chapters = list('volumes').flatMap((v) =>
  list(join('volumes', v)).filter((c) => /^\d\d-/.test(c)).map((c) => ({
    label: `${v.slice(0, 2) === 'v1' ? '' : `${v.slice(0, 2).toUpperCase()} `}Ch ${Number(c.slice(0, 2))}`,
    dir: join('volumes', v, c),
  })));

// Tracker rows: | Concept | Fig | Tables | Level | Next | Evidence |. Evidence opens with its
// date (the year left off in October 2026), which is when the concept was last tested.
const problems = [];
function trackerRows({ label, dir }) {
  const rows = [];
  let on = false;
  for (const line of read(join(dir, 'EXERCISES.md')).split(/\r?\n/)) {
    if (/^### Comprehension/.test(line)) on = true;
    else if (/^#{2,3} /.test(line)) on = false;
    if (!on || !line.startsWith('|')) continue;
    const c = line.trim().replace(/^\||\|$/g, '').split(/(?<!\\)\|/).map((s) => s.trim());
    if (!c[0] || !/^[0-4]/.test(c[3] ?? '')) continue;
    if (!/^[0-4]$/.test(c[3])) continue; // "3 (Ch 2)": a pointer to another chapter's row
    const concept = c[0].replace(/\*\*/g, '');
    if (c.length !== 6) problems.push(`${label} · ${clip(concept, 50)}: ${c.length} cells, expected 6`);
    const m = /^(?:(\d{4})-)?(\d\d-\d\d)/.exec(c[5] ?? '');
    if (!m && c[3] !== '0') problems.push(`${label} · ${clip(concept, 50)}: evidence doesn't open with a date`);
    if ((c[5] ?? '').length > 650) problems.push(`${label} · ${clip(concept, 50)}: evidence over 650 characters, move the old part to the log`);
    rows.push({
      label, concept, level: Number(c[3]), next: c[4] === '—' ? '' : c[4] ?? '',
      tested: m ? `${m[1] ?? '2026'}-${m[2]}` : 'never',
    });
  }
  return rows;
}

const roundFiles = list('docs').filter((f) => /^round-.*\.md$/.test(f));
function usedNames() {
  const names = new Set();
  const cap = "[A-ZÁÉÍÓÚÑ][\\wáéíóúñü']*";
  const re = new RegExp(`\\bWe(?:'re|’re| are) (?:the )?(${cap}(?: (?:(?:de|del|la|las|los|el|y) )*${cap})*)`, 'g');
  for (const f of roundFiles)
    for (const m of read(join('docs', f)).matchAll(re)) names.add(m[1].replace(/[.']+$/, ''));
  return [...names].sort((a, b) => a.localeCompare(b));
}

const [mode, ...args] = process.argv.slice(2);

if (mode === 'used') {
  const sources = [...roundFiles.map((f) => join('docs', f)), 'docs/rounds-done.md', 'docs/practice.md',
    ...list('docs/keys').map((f) => join('docs/keys', f)),
    ...chapters.flatMap((c) => ['EXERCISES.md', 'EXERCISES-log.md'].map((f) => join(c.dir, f)))];
  const texts = sources.map((p) => [p, read(p).toLowerCase()]);
  for (const name of args) {
    const hits = texts.filter(([, t]) => t.includes(name.toLowerCase())).map(([p]) => p);
    console.log(`${hits.length ? 'USED' : 'free'}  ${name}${hits.length ? `  (${hits[0]})` : ''}`);
  }
} else if (mode === 'tables') {
  const schema = chapters.map((c) => [c.label, read(join(c.dir, 'schema.sql'))]);
  for (const table of args) {
    const esc = table.replace(/[^\w]/g, '');
    const hit = schema.map(([label, sql]) => [label, new RegExp(`^create table "?${esc}"? \\(\\r?\\n([\\s\\S]*?)^\\);`, 'm').exec(sql)]).find(([, m]) => m);
    if (!hit) { console.log(`?? ${table}: no such table`); continue; }
    const cols = hit[1][1].split(/\r?\n/).map((l) => l.replace(/--.*$/, '').replace(/\s+/g, ' ').replace(/,\s*$/, '').trim()).filter(Boolean);
    console.log(`${table} (${hit[0]})`);
    for (const col of cols) console.log(`  ${col}`);
    // Columns a later figure (or chapter) adds.
    for (const [label, sql] of schema)
      for (const m of sql.replace(/--.*$/gm, '').matchAll(new RegExp(`^alter table "?${esc}"?\\s([^;]*);`, 'gm')))
        console.log(`  + ${m[1].replace(/\s+/g, ' ').trim()} (${label})`);
  }
} else if (mode) {
  console.error('Usage: npm run round [-- used "Name" … | -- tables name …]');
  process.exitCode = 1;
} else {
  const rows = chapters.flatMap(trackerRows);
  const oldest = (a, b) => (a.tested === 'never' ? '' : a.tested).localeCompare(b.tested === 'never' ? '' : b.tested);
  const gaps = rows.filter((r) => r.level < 4).sort((a, b) => a.level - b.level || oldest(a, b));
  const fours = rows.filter((r) => r.level === 4).sort(oldest);
  const show = (r) => console.log(`${r.level} · ${r.tested} · ${r.label} · ${clip(r.concept, 80)}${r.next ? ` → ${clip(r.next, 220)}` : ''}`);

  const per = chapters.map((c) => [c.label, rows.filter((r) => r.label === c.label)]).filter(([, r]) => r.length);
  console.log(`At 4: ${fours.length} of ${rows.length} (${per.map(([l, r]) => `${l} ${r.filter((x) => x.level === 4).length}/${r.length}`).join(', ')})`);

  const pending = read('TODO.md').split(/^(?=## )/m).filter((s) => /^## .*question round/i.test(s));
  console.log(`\nPENDING ROUND${pending.length ? '' : ': none'}`);
  for (const s of pending) console.log(s.split(/\r?\n/).filter((l) => /^## |^- \[/.test(l)).map((l) => clip(l, 130)).join('\n'));

  console.log(`\nGAPS (${gaps.length}) · level · last tested · concept → next`);
  gaps.forEach(show);
  console.log('\nOLDEST 4s, for maintenance');
  fours.slice(0, 8).forEach(show);

  const names = usedNames();
  console.log(`\nUSED SCENARIO NAMES (${names.length}, from the round files; check a new one with "used")\n${names.join(', ')}`);
  if (problems.length) console.log(`\nPROBLEMS\n${problems.join('\n')}`);
}
