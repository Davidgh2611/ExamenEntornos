const express = require('express');
const { Pool } = require('pg');
const path = require('path');

const app = express();
const port = 3000;

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

const pool = new Pool({
  user: 'navidad',
  host: 'localhost',
  database: 'navidad_db',
  password: 'secreto',
  port: 5432
});

app.get('/', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM regalos ORDER BY fecha_entrega');
    res.render('index', { regalos: result.rows });
  } catch (err) {
    res.send(err);
  }
});

app.listen(port, () => {
  console.log(`Servidor corriendo en http://localhost:${port}`);
});
