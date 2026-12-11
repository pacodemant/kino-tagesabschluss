// Rendert eine Anleitungs-HTML zu PDF (Seitenformat aus @page der HTML)
// plus Vorschau-PNGs je section.seite.
// Aufruf: node pdf.js <ziel.pdf> [anleitung.html | kurz.html]
// Ziel-PDFs gehören nach .dev/anleitung/ (Projektordner, nicht Downloads).
const path = require('path');
const { chromium } = require(path.join(__dirname, '..', 'e2e', 'node_modules', 'playwright'));
(async () => {
  const html = process.argv[3] || 'anleitung.html';
  const name = path.basename(html, '.html');
  const b = await chromium.launch({ channel: 'chrome' });
  const p = await b.newPage({ viewport: { width: 1123, height: 1123 } });
  await p.goto('file://' + path.join(__dirname, html));
  await p.waitForTimeout(800);
  await p.pdf({ path: process.argv[2], preferCSSPageSize: true, printBackground: true });
  const seiten = await p.$$('section.seite');
  for (let i = 0; i < seiten.length; i++) await seiten[i].screenshot({ path: path.join(__dirname, `vorschau_${name}_${i + 1}.png`) });
  await b.close();
})();
