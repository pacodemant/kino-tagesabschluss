// Baut aus anleitung.html (Fassung A) eine Word-Datei, die sich in Pages
// oder Word weiterbearbeiten lässt. Layout: je Seite eine unsichtbare
// Tabelle mit zwei Spalten; Bild + Text nebeneinander als innere Tabelle.
// Bilder sind genau die Ausschnitte aus der HTML (Element-Screenshots).
// Aufruf: node word.js <ziel.docx>   (Ziel z. B. .dev/anleitung/)
const path = require('path');
const fs = require('fs');
const { chromium } = require(path.join(__dirname, '..', 'e2e', 'node_modules', 'playwright'));
const d = require('docx');

const BILDER = path.join(__dirname, 'word_bilder');
const MM = 56.7; // Twips pro mm

async function auslesen() {
  fs.mkdirSync(BILDER, { recursive: true });
  const b = await chromium.launch({ channel: 'chrome' });
  const p = await b.newPage({ viewport: { width: 1123, height: 794 }, deviceScaleFactor: 4 });
  await p.goto('file://' + path.join(__dirname, 'anleitung.html'));
  await p.waitForTimeout(800);
  const bilder = await p.$$('.handy, .ausschnitt');
  for (let i = 0; i < bilder.length; i++) {
    await bilder[i].evaluate((el, n) => { el.dataset.n = n; }, i);
    await bilder[i].screenshot({ path: path.join(BILDER, `b${i}.png`) });
  }
  const seiten = await p.evaluate(() => {
    const runs = (el, fett = false) => {
      const out = [];
      for (const k of el.childNodes) {
        if (k.nodeType === 3) out.push({ text: k.textContent.replace(/[ \t\r\n]+/g, ' '), fett });
        else if (k.tagName === 'BR') out.push({ br: true });
        else out.push(...runs(k, fett || k.tagName === 'B'));
      }
      return out;
    };
    const mt = (el) => parseFloat(getComputedStyle(el).marginTop) || 0;
    const items = (el) => {
      const out = [];
      for (const k of el.children) {
        const c = k.classList;
        if (c.contains('handy') || c.contains('ausschnitt')) {
          const r = k.getBoundingClientRect();
          out.push({ t: 'bild', n: k.dataset.n, w: r.width, h: r.height, mt: mt(k) });
        } else if (c.contains('block')) {
          out.push({ t: 'block', mt: mt(k), links: items({ children: [k.children[0]] }), rechts: items({ children: [k.children[1]] }) });
        } else if (c.contains('fall')) {
          out.push({ t: 'frage', runs: runs(k.querySelector('.frage')) });
          out.push({ t: 'p', runs: runs(k.querySelector('p')) });
        } else if (['kopf', 'kursiv', 'offen', 'hinweis'].some((x) => c.contains(x))) {
          out.push({ t: [...c].find((x) => ['kopf', 'kursiv', 'offen', 'hinweis'].includes(x)), runs: runs(k), mt: mt(k) });
        } else if (k.tagName === 'P') {
          out.push({ t: 'p', runs: runs(k) });
        } else out.push(...items(k));
      }
      return out;
    };
    return [...document.querySelectorAll('section.seite')].map((s) => ({
      titel: s.querySelector('.titel')?.textContent.trim(),
      spalten: [...s.querySelector('.spalten').children].map((sp) => items(sp)),
    }));
  });
  await b.close();
  return seiten;
}

const SCHRIFT = { serif: 'Georgia', sans: 'Helvetica' };
const keinRand = { style: d.BorderStyle.NONE, size: 0, color: 'FFFFFF' };
const keineRaender = { top: keinRand, bottom: keinRand, left: keinRand, right: keinRand, insideHorizontal: keinRand, insideVertical: keinRand };

function textRuns(runs, basis) {
  const out = [];
  let anfang = true;
  for (const r of runs) {
    if (r.br) { out.push(new d.TextRun({ ...basis, break: 1 })); anfang = true; continue; }
    let t = r.text.replace(/ /g, ' ');
    if (anfang) t = t.replace(/^ +/, '');
    if (!t) continue;
    anfang = false;
    out.push(new d.TextRun({ ...basis, text: t, bold: r.fett || basis.bold }));
  }
  // Leerzeichen am Ende entfernen
  return out;
}

function absatz(it) {
  const body = { font: SCHRIFT.serif, size: 19 };
  switch (it.t) {
    case 'kopf':
      return new d.Paragraph({
        children: textRuns(it.runs, { font: SCHRIFT.sans, size: 30, bold: true }),
        shading: { type: d.ShadingType.CLEAR, fill: 'FF9800', color: 'auto' },
        spacing: { before: Math.round(it.mt * 0.2646 * MM), after: Math.round(3 * MM), line: 260 },
        indent: { left: 60, right: 60 },
        keepNext: true,
      });
    case 'p':
      return new d.Paragraph({ children: textRuns(it.runs, body), spacing: { after: Math.round(2.2 * MM), line: 300 } });
    case 'frage':
      return new d.Paragraph({ children: textRuns(it.runs, { font: SCHRIFT.sans, size: 21, bold: true }), spacing: { before: Math.round(1.5 * MM), after: 40 }, keepNext: true });
    case 'kursiv':
      return new d.Paragraph({ children: textRuns(it.runs, { font: SCHRIFT.sans, size: 17, italics: true }), spacing: { before: Math.round(3 * MM), line: 260 } });
    case 'hinweis':
      return new d.Paragraph({
        children: textRuns(it.runs, { ...body, size: 18 }),
        shading: { type: d.ShadingType.CLEAR, fill: 'FFF3E0', color: 'auto' },
        border: { left: { style: d.BorderStyle.SINGLE, size: 27, color: 'FF9800', space: 6 } },
        spacing: { before: Math.round(2 * MM), after: Math.round(2 * MM), line: 280 },
        indent: { left: 120 },
      });
    case 'offen': {
      const r = { style: d.BorderStyle.DASHED, size: 6, color: '999999', space: 4 };
      return new d.Paragraph({
        children: textRuns(it.runs, { font: SCHRIFT.sans, size: 18, italics: true, color: '777777' }),
        border: { top: r, bottom: r, left: r, right: r },
        spacing: { before: Math.round(3 * MM) },
        indent: { left: 80, right: 80 },
      });
    }
  }
  throw new Error('unbekannt: ' + it.t);
}

function bild(it) {
  return new d.Paragraph({
    spacing: { before: Math.round(it.mt * 0.2646 * MM), after: 0 },
    children: [new d.ImageRun({ type: 'png', data: fs.readFileSync(path.join(BILDER, `b${it.n}.png`)), transformation: { width: Math.round(it.w), height: Math.round(it.h) } })],
  });
}

function inhalt(items, breiteMm) {
  const out = [];
  for (const it of items) {
    if (it.t === 'bild') out.push(bild(it));
    else if (it.t === 'block') {
      const bildBreite = Math.max(...it.links.filter((x) => x.t === 'bild').map((x) => x.w), 0) * 0.2646 + 4;
      const lw = Math.round(bildBreite * MM), rw = Math.round(breiteMm * MM) - lw;
      if (it.mt) out.push(new d.Paragraph({ spacing: { before: 0, after: 0 }, children: [new d.TextRun({ text: '', size: 8 })] }));
      out.push(new d.Table({
        width: { size: lw + rw, type: d.WidthType.DXA }, columnWidths: [lw, rw], borders: keineRaender, layout: d.TableLayoutType.FIXED,
        rows: [new d.TableRow({ children: [
          new d.TableCell({ width: { size: lw, type: d.WidthType.DXA }, borders: keineRaender, margins: { left: 0, right: 0, top: 0, bottom: 0 }, children: inhalt(it.links, bildBreite) }),
          new d.TableCell({ width: { size: rw, type: d.WidthType.DXA }, borders: keineRaender, margins: { left: 0, right: 0, top: 0, bottom: 0 }, children: inhalt(it.rechts, breiteMm - bildBreite) }),
        ] })],
      }));
    } else out.push(absatz(it));
  }
  if (!out.length || out[out.length - 1] instanceof d.Table) out.push(new d.Paragraph({ children: [] }));
  return out;
}

(async () => {
  const ziel = process.argv[2];
  if (!ziel) throw new Error('Aufruf: node word.js <ziel.docx>');
  const seiten = await auslesen();
  const spalte = 133, luecke = 9; // mm, wie .spalten in anleitung.html
  const sections = seiten.map((s) => {
    const zellen = s.spalten.map((items) => new d.TableCell({ width: { size: Math.round(spalte * MM), type: d.WidthType.DXA }, borders: keineRaender, margins: { left: 0, right: 0, top: 0, bottom: 0 }, children: inhalt(items, spalte) }));
    const tab = new d.Table({
      width: { size: Math.round((2 * spalte + luecke) * MM), type: d.WidthType.DXA },
      columnWidths: [Math.round(spalte * MM), Math.round(luecke * MM), Math.round(spalte * MM)],
      borders: keineRaender, layout: d.TableLayoutType.FIXED,
      rows: [new d.TableRow({ children: [zellen[0], new d.TableCell({ width: { size: Math.round(luecke * MM), type: d.WidthType.DXA }, borders: keineRaender, children: [new d.Paragraph({ children: [] })] }), zellen[1]] })],
    });
    const kinder = [];
    if (s.titel) kinder.push(new d.Paragraph({
      alignment: d.AlignmentType.CENTER,
      shading: { type: d.ShadingType.CLEAR, fill: '000000', color: 'auto' },
      spacing: { after: Math.round(5 * MM) },
      children: [new d.TextRun({ text: s.titel, font: SCHRIFT.sans, size: 50, bold: true, color: 'FFFFFF' })],
    }));
    kinder.push(tab, new d.Paragraph({ spacing: { before: 0, after: 0 }, children: [new d.TextRun({ text: '', size: 2 })] }));
    return {
      properties: { page: { size: { width: 11906, height: 16838, orientation: d.PageOrientation.LANDSCAPE }, margin: { top: Math.round(9 * MM), bottom: Math.round(7 * MM), left: Math.round(11 * MM), right: Math.round(11 * MM) } } },
      children: kinder,
    };
  });
  const doc = new d.Document({ styles: { default: { document: { run: { font: SCHRIFT.serif, size: 19 } } } }, sections });
  fs.writeFileSync(ziel, await d.Packer.toBuffer(doc));
  console.log('geschrieben:', ziel, '·', seiten.length, 'Seiten');
})();
