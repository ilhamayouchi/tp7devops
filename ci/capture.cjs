const { chromium } = require('playwright');
(async () => {
  const browser = await chromium.launch({ channel: 'chrome' });
  try {
    const page = await browser.newPage({ viewport: { width: 1440, height: 980 } });
    const url = process.env.SONAR_HOST_URL;
    const login = await page.request.post(url + '/api/authentication/login', {
      form: { login: 'admin', password: process.env.SQ_PASSWORD }
    });
    if (!login.ok()) throw Error('Connexion impossible');
    for (const [name, path] of Object.entries({
      tableau: 'dashboard?id=mon-app-qualite',
      problemes: 'project/issues?id=mon-app-qualite&resolved=false'
    })) {
      await page.goto(url + '/' + path);
      await page.waitForTimeout(5000);
      await page.screenshot({ path: 'resultats/' + name + '.png' });
    }
  } finally { await browser.close(); }
})();
