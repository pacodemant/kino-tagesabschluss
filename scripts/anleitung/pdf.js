const { chromium } = require(require('path').join(__dirname, '..', 'e2e', 'node_modules', 'playwright'));
(async () => {
  const b = await chromium.launch({ channel: 'chrome' });
  const p = await b.newPage({ viewport: { width: 1123, height: 794 } });
  await p.goto('file://' + __dirname + '/anleitung.html');
  await p.waitForTimeout(800);
  await p.pdf({ path: process.argv[2], format: 'A4', landscape: true, printBackground: true });
  const seiten = await p.$$('section.seite');
  for (let i = 0; i < seiten.length; i++) await seiten[i].screenshot({ path: `vorschau_${i + 1}.png` });
  await b.close();
})();
