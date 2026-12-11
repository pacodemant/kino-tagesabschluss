const { L, start, dump, shot } = require('./setup');
const path = require('path');
async function scan(page, i) {
  const knoepfe = page.locator('flt-semantics', { hasText: /^\s*Beleg scannen\s*$/ }).filter({ hasNot: page.locator('flt-semantics') });
  const [fc] = await Promise.all([page.waitForEvent('filechooser', { timeout: 8000 }), knoepfe.nth(i).click({ force: true })]);
  await fc.setFiles(path.join(__dirname, 'beleg.png'));
  await page.waitForTimeout(4000);
}
(async () => {
  const { server, browser, page } = await start();
  try {
    await L.klicke(page, 'Schauburg (SB)', { warte: 2500 });
    await L.klicke(page, 'Kassenabrechnung (4 Schritte)', { warte: 2000 });
    for (const a of ['2', '10', '30', '40', '20']) await L.tippeWeiter(page, a);
    await page.keyboard.press('Escape');
    await page.waitForTimeout(800);
    await shot(page, '10_schritt1');
    await L.klicke(page, 'Umsätze eingeben (2/4)', { warte: 1500 });
    await shot(page, '11_popup_erledigt');
    await L.klicke(page, 'Ja, weiter', { warte: 1500 });
    await L.klicke(page, 'Bestätigen', { warte: 2500 });
    await page.keyboard.type('35000'); await page.keyboard.press('Enter'); await page.waitForTimeout(500);
    await page.keyboard.type('40000'); await page.keyboard.press('Escape'); await page.waitForTimeout(800);
    await page.mouse.click(200, 115); await page.waitForTimeout(500);
    await shot(page, '20_schritt2_leer');
    await page.mouse.click(345, 518); await page.waitForTimeout(1200);
    await dump(page, '21_beleg_aufgeklappt');
    await page.mouse.click(345, 518); await page.waitForTimeout(1000);
    await scan(page, 0);
    await shot(page, '22_scan_ergebnis');
    await L.klicke(page, 'übernehmen', { warte: 2000 });
    await scan(page, 1); await L.klicke(page, 'übernehmen', { warte: 2000 });
    await L.klicke(page, 'Übertrag auf Umschlag (3/4)', { warte: 2000 });
    await dump(page, '24_beleg_fehlt');
    await page.keyboard.press('Escape'); await page.waitForTimeout(1200);
    await scan(page, 2); await L.klicke(page, 'übernehmen', { warte: 2000 });
    await shot(page, '23_schritt2_fertig');
    await L.klicke(page, 'Übertrag auf Umschlag (3/4)', { warte: 2500 });
    await dump(page, '30_schritt3');
    await L.scrolleNachUnten(page);
    await shot(page, '31_schritt3_unten');
    await L.klicke(page, 'Abrechnung an Büro senden', { warte: 2000 });
    await dump(page, '32_senden_rueckfrage');
    await L.klicke(page, 'Senden', { warte: 3500 });
    await dump(page, '33_gesendet');
    for (const t of ['OK', 'Verstanden', 'Schließen']) { try { await L.klicke(page, t, { warte: 1500 }); break; } catch (e) {} }
    await dump(page, '34_nach_senden');
    await L.klicke(page, 'Barumsatz f. Umschlag stückeln', { warte: 2500 });
    await dump(page, '40_schritt4');
    await L.klicke(page, '… fertig.', { warte: 2500 });
    await dump(page, '41_nach_fertig');
    for (const t of ['OK', 'Verstanden']) { try { await L.klicke(page, t, { warte: 1500 }); } catch (e) {} }
    await dump(page, '50_startmenue_haken');
    await L.klicke(page, 'Verlauf', { warte: 2000 });
    await dump(page, '51_verlauf');
  } catch (e) { console.log('FEHLER', e.message); await dump(page, '99_fehler'); }
  await browser.close(); server.close();
})();
