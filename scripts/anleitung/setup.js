// Screenshots für die Bedienungsanleitung (Run 528b). Spielt eine SB-Abrechnung
// im Browser durch, mit gespielter Einrichtung (erfundene TIDs 9900000x) und
// Testantworten für Flurbocash und Belegscan: nichts geht nach draußen.
// Ablauf: flutter build web --release --no-web-resources-cdn; node beleg.js beleg.png;
// node final.js; node pdf.js <ziel.pdf>. Bilder landen in shots/ (nicht im Git).
const fs = require('fs');
const path = require('path');
const E2E_PFAD = path.join(__dirname, '..', 'e2e');
const L = require(E2E_PFAD + '/lib');
const SHOTS = path.join(__dirname, 'shots');

const PREFS = {
  'flutter.dev_api_upload_aktiv': true,
  'flutter.api_upload_url': 'https://fc.beispiel.test',
  'flutter.flurbocash_api_key_kino_01': 'demo',
  'flutter.anthropic_api_key': 'demo',
  'flutter.terminals_kino_01': JSON.stringify([
    { tid: '99000001', nummer: '1', kinokasse: true },
    { tid: '99000002', nummer: '2' },
    { tid: '99000003', nummer: '3' },
  ]),
};
const BELEGE = [
  { tid: '99000001', arten: [['girocard', 18000], ['Visa', 7000]] },
  { tid: '99000002', arten: [['girocard', 12000], ['Mastercard', 4500]] },
  { tid: '99000003', arten: [['girocard', 13500], ['Visa', 5000]] },
];
let scanNr = 0;
const heute = new Date();
const datum = `${String(heute.getDate()).padStart(2, '0')}.${String(heute.getMonth() + 1).padStart(2, '0')}.${heute.getFullYear()}`;

async function start() {
  const { server, url } = await L.starteServer(path.join(__dirname, '..', '..', 'build', 'web'));
  const { chromium } = require(E2E_PFAD + '/node_modules/playwright');
  const browser = await chromium.launch({ channel: 'chrome' });
  const ctx = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
  await ctx.addInitScript((prefs) => {
    if (!localStorage.getItem('setup_done')) {
      for (const [k, v] of Object.entries(prefs)) localStorage.setItem(k, JSON.stringify(v));
      localStorage.setItem('setup_done', '1');
    }
  }, PREFS);
  const cors = { 'Access-Control-Allow-Origin': '*', 'Access-Control-Allow-Headers': '*', 'Access-Control-Allow-Methods': '*', 'Content-Type': 'application/json' };
  await ctx.route('https://fc.beispiel.test/**', async (r) => {
    const u = r.request().url();
    if (r.request().method() === 'OPTIONS') return r.fulfill({ status: 204, headers: cors });
    if (u.includes('/ensure')) return r.fulfill({ status: 200, headers: cors, body: JSON.stringify({ report_id: 4711 }) });
    return r.fulfill({ status: 200, headers: cors, body: JSON.stringify({ settlements: [{ settlement_number: 1 }] }) });
  });
  await ctx.route('https://api.anthropic.com/**', async (r) => {
    if (r.request().method() === 'OPTIONS') return r.fulfill({ status: 204, headers: cors });
    const b = BELEGE[scanNr++ % BELEGE.length];
    const gesamt = b.arten.reduce((s, a) => s + a[1], 0);
    const text = JSON.stringify({ kein_terminal_beleg: false, terminal_id: b.tid, datum, uhrzeit: '23:41',
      beleg_nr_von: '0001', beleg_nr_bis: '0024', zahlungsarten: b.arten.map(([art, c]) => ({ art, betrag_cent: c })),
      gesamt_betrag_cent: gesamt, trinkgeld_cent: null, hinweis: null });
    return r.fulfill({ status: 200, headers: cors, body: JSON.stringify({ content: [{ type: 'text', text }] }) });
  });
  const page = await ctx.newPage();
  page.on('pageerror', (e) => console.log('[Seitenfehler]', e.message));
  await page.goto(url);
  await page.waitForTimeout(5000);
  await page.evaluate(() => { const k = document.querySelector('flt-semantics-placeholder'); if (k) k.click(); });
  await page.waitForTimeout(1200);
  return { server, browser, ctx, page };
}
async function shot(page, name) {
  fs.mkdirSync(SHOTS, { recursive: true });
  await page.screenshot({ path: path.join(SHOTS, name + '.png') });
}
async function dump(page, name) {
  await shot(page, name);
  console.log(`--- ${name}: ${(await L.seitenText(page)).slice(0, 900)}`);
}
module.exports = { L, start, shot, dump };
