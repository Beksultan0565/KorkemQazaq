// server.js
const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
const bcrypt = require('bcryptjs'); // bcryptjs — проще в установке на Windows
const jwt = require('jsonwebtoken');

const app = express();
app.use(express.json());
// Для разработки — разрешаем все источники. В проде укажите конкретный origin.
app.use(cors({ origin: true }));

const pool = new Pool({
  user: process.env.PGUSER || 'postgres',
  host: process.env.PGHOST || '127.0.0.1',
  database: process.env.PGDATABASE || 'korkem_kaz',
  password: process.env.PGPASSWORD || '7780',
  port: process.env.PGPORT ? parseInt(process.env.PGPORT) : 5432,
});


async function initDB() {
  const createTableSQL = `
    CREATE TABLE IF NOT EXISTS users (
      id SERIAL PRIMARY KEY,
      username TEXT UNIQUE NOT NULL,
      password TEXT NOT NULL
    );
  `;
  await pool.query(createTableSQL);
}

initDB().catch(err => {
  console.error('DB initialization error:', err);
  process.exit(1);
});


function createToken(user) {
  if (!process.env.JWT_SECRET) return null;
  return jwt.sign({ id: user.id, username: user.username }, process.env.JWT_SECRET, { expiresIn: '7d' });
}


app.post('/register', async (req, res) => {
  try {
    
    const username = (req.body.email || req.body.username || '').trim().toLowerCase();
    const password = req.body.password;

    if (!username || !password) return res.status(400).json({ error: 'Email (или username) и пароль обязательны' });

    const { rows: existing } = await pool.query('SELECT id FROM users WHERE username = $1', [username]);
    if (existing.length) return res.status(400).json({ error: 'Пользователь уже существует' });

    const hashed = await bcrypt.hash(password, 10);
    const insertSQL = 'INSERT INTO users (username, password) VALUES ($1, $2) RETURNING id, username';
    const { rows } = await pool.query(insertSQL, [username, hashed]);

    const user = { id: rows[0].id, username: rows[0].username };
    const token = createToken(user);

    res.json({ message: 'User registered', user, token });
  } catch (err) {
    if (err.code === '23505') { 
      return res.status(400).json({ error: 'Пользователь уже существует' });
    }
    console.error(err);
    res.status(500).json({ error: err.message });
  }
});


app.post('/login', async (req, res) => {
  try {
    const username = (req.body.email || req.body.username || '').trim().toLowerCase();
    const password = req.body.password;

    if (!username || !password) return res.status(400).json({ error: 'Email (или username) и пароль обязательны' });

    const { rows } = await pool.query('SELECT id, username, password FROM users WHERE username = $1', [username]);
    const user = rows[0];
    if (!user) return res.status(401).json({ error: 'Неверные учетные данные' });

    const valid = await bcrypt.compare(password, user.password);
    if (!valid) return res.status(401).json({ error: 'Неверные учетные данные' });

    const safeUser = { id: user.id, username: user.username };
    const token = createToken(safeUser);

    res.json({ message: 'Login successful', user: safeUser, token });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: err.message });
  }
});


app.get('/users', async (req, res) => {
  try {
    const { rows } = await pool.query('SELECT id, username FROM users ORDER BY id');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: err.message });
  }
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
