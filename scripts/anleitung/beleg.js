const { chromium } = require(require('path').join(__dirname, '..', 'e2e', 'node_modules', 'playwright'));
(async () => {
  const b = await chromium.launch({ channel: 'chrome' });
  const p = await b.newPage({ viewport: { width: 420, height: 700 } });
  await p.goto('file://' + require('path').join(__dirname, '..', '..', '.dev', 'kassenberichte dummies', 'html', 'ec_tagesabschluss_beleg.html'));
  await p.screenshot({ path: process.argv[2], fullPage: true });
  await b.close();
})();
