const express = require('express');

const app = express();
const port = process.env.PORT || 8080;

app.get('/healthz', (_req, res) => {
  res.status(200).json({ status: 'ok' });
});

app.get('/', (_req, res) => {
  res.status(200).send('Contoso CTO demo running on Azure App Service');
});

app.listen(port, () => {
  console.log(`App listening on port ${port}`);
});
