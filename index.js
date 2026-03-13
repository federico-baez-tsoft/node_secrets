const express = require('express');
const app = express();

const PORT = 3000;
const SECRET_KEY = 'sk_live_abcdef1234567890abcdef1234567890abcdef';

app.get('/', (req, res) => {
  res.send('Hello World! Secret: ' + SECRET_KEY);
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});