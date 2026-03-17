const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const mysql = require('mysql2');
const bcrypt = require('bcrypt');
const path = require('path');

const app = express();
const port = 3000;

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'Root@1234',
  database: 'e_rail', 
  port: 3306
});



db.connect((err) => {
  if (err) {
    console.error('MySQL connection failed:', err);
    process.exit(1);
  }
  console.log('Connected to MySQL');
});

app.use(cors());
app.use(bodyParser.json());
app.use(express.static('public'));

// Login
app.post('/api/login', async (req, res) => {
  const email = req.body.email.trim().toLowerCase();
  const password = req.body.password.trim();

  db.query('SELECT * FROM Users WHERE email = ?', [email], async (err, results) => {
    if (err) return res.status(500).send(err);
    if (results.length === 0) return res.status(401).send({ message: 'Invalid credentials' });

    const user = results[0];
    const storedPassword = user.password;

    let isMatch = false;

    if (storedPassword.startsWith('$2a$') || storedPassword.startsWith('$2b$') || storedPassword.startsWith('$2y$')) {
      isMatch = await bcrypt.compare(password, storedPassword);
    } else {
      isMatch = (password === storedPassword);
    }

    if (!isMatch) return res.status(401).send({ message: 'Invalid credentials' });

    res.send({
      message: 'Login successful',
      user: {
        id: user.user_id,
        user_name: user.user_name,
        email: user.email,
        phone: user.phone
      }
    });
  });
});

// Register
app.post('/api/register', async (req, res) => {
  const name = req.body.name.trim();
  const email = req.body.email.trim().toLowerCase();
  const phone = req.body.phone.trim();
  const password = req.body.password.trim();

  const hashedPassword = await bcrypt.hash(password, 10);

  db.query(
    'INSERT INTO Users (user_name, email, phone, password) VALUES (?, ?, ?, ?)',
    [name, email, phone, hashedPassword],
    (err) => {
      if (err) return res.status(500).send(err);
      res.send({ message: 'User registered!' });
    }
  );
});

// Get trains
app.get('/api/trains', (req, res) => {
  let { from, to } = req.query;

  if (from) from = from.trim().toLowerCase();
  if (to) to = to.trim().toLowerCase();

  let query = 'SELECT * FROM Trains WHERE LOWER(source) = ? AND LOWER(destination) = ?';
  const values = [from, to];

  db.query(query, values, (err, results) => {
    if (err) return res.status(500).send(err);
    res.send(results);
  });
});

// Reserve
app.post('/api/reserve', (req, res) => {
  const { user_id, train_id, seats_reserved, total_amount, reservation_date, travel_class, quota } = req.body;

  db.query(
    `INSERT INTO Reservations 
    (user_id, train_id, reservation_date, seats_reserved, total_amount, status, travel_class, quota) 
    VALUES (?, ?, ?, ?, ?, 'Confirmed', ?, ?)`,
    [user_id, train_id, reservation_date, seats_reserved, total_amount, travel_class, quota],
    (err, result) => {
      if (err) return res.status(500).send(err);

      db.query(
        'SELECT * FROM Trains WHERE train_id = ?',
        [train_id],
        (err2, trains) => {
          if (err2) return res.status(500).send(err2);

          const train = trains[0];
          res.send({
            message: 'Reservation successful',
            reservation_id: result.insertId,
            ticket: {
              user_id,
              train_id,
              seats_reserved,
              total_amount,
              reservation_date,
              travel_class,
              quota,
              from: train.source,
              to: train.destination,
              train_name: train.train_name,
              train_status: train.status,
              status: 'Confirmed'
            }
          });
        }
      );
    }
  );
});

// Get user reservations (includes train_status)
app.get('/api/reservations/:user_id', (req, res) => {
  const userId = req.params.user_id;

  db.query(`
    SELECT r.*, t.train_name, t.source, t.destination, t.status AS train_status 
    FROM Reservations r
    JOIN Trains t ON r.train_id = t.train_id
    WHERE r.user_id = ?
    ORDER BY r.reservation_date DESC
  `, [userId], (err, rows) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ message: 'Failed to fetch reservations' });
    }

    res.json(rows);
  });
});

// Cancel reservation manually
app.put('/api/cancel/:reservation_id', (req, res) => {
  const reservationId = req.params.reservation_id;

  db.query(
    "UPDATE Reservations SET status = 'Cancelled' WHERE reservation_id = ?",
    [reservationId],
    (err, result) => {
      if (err) return res.status(500).send({ message: 'Cancellation failed', error: err });

      res.send({ message: 'Ticket cancelled successfully' });
    }
  );
});

// Cancel a train and all related tickets
app.put('/api/trains/cancel/:train_id', (req, res) => {
  const trainId = req.params.train_id;

  db.query("UPDATE Trains SET status = 'Cancelled' WHERE train_id = ?", [trainId], (err) => {
    if (err) return res.status(500).send({ message: "Failed to cancel train", error: err });

    db.query("UPDATE Reservations SET status = 'Cancelled' WHERE train_id = ?", [trainId], (err2) => {
      if (err2) return res.status(500).send({ message: "Train cancelled, but ticket update failed", error: err2 });

      res.send({ message: "Train and related tickets cancelled successfully" });
    });
  });
});

app.listen(port, () => {
  console.log(`Server running at http://localhost:${port}`);
});
