-- ============================================
-- SQL Mastery - LexiGuard Queries
-- ============================================

-- ===================
-- TABEL AANMAKEN
-- ===================

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TEXT DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS invoices (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date TEXT NOT NULL,
    created_at TEXT DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- ===================
-- DATA INVOEGEN
-- ===================

INSERT INTO users (username, email) VALUES ('freek', 'freek@lexiguard.nl');
INSERT INTO users (username, email) VALUES ('anna', 'anna@lexiguard.nl');
INSERT INTO users (username, email) VALUES ('sam', 'sam@lexiguard.nl');
INSERT INTO users (username, email) VALUES ('jan', 'jan@lexiguard.nl');
INSERT INTO users (username, email) VALUES ('jasper', 'jasper@lexiguard.nl');

INSERT INTO invoices (user_id, amount, due_date) VALUES (1, 249.99, '2026-05-01');
INSERT INTO invoices (user_id, amount, due_date) VALUES (2, 89.50, '2026-05-15');
INSERT INTO invoices (user_id, amount, due_date) VALUES (1, 175.00, '2026-06-01');

-- ===================
-- SELECT QUERIES
-- ===================

-- Alle gebruikers
SELECT * FROM users;

-- Zoeken op naam met wildcard
SELECT * FROM users WHERE username LIKE 'j%';

-- ===================
-- JOINS
-- ===================

-- INNER JOIN: alleen gebruikers MET facturen
SELECT users.username, invoices.amount, invoices.due_date
FROM users
INNER JOIN invoices ON users.id = invoices.user_id;

-- LEFT JOIN: alle gebruikers, ook ZONDER facturen
SELECT users.username, invoices.amount, invoices.due_date
FROM users
LEFT JOIN invoices ON users.id = invoices.user_id;

-- Gebruikers ZONDER facturen vinden
SELECT users.username
FROM users
LEFT JOIN invoices ON users.id = invoices.user_id
WHERE invoices.id IS NULL;

-- ===================
-- AGGREGATIES
-- ===================

-- Aantal facturen en totaalbedrag per gebruiker
SELECT
    users.username,
    COUNT(invoices.id) AS aantal_facturen,
    COALESCE(SUM(invoices.amount), 0) AS totaal_bedrag
FROM users
LEFT JOIN invoices ON users.id = invoices.user_id
GROUP BY users.id;

-- Alleen gebruikers met meer dan 100 euro aan facturen
SELECT
    users.username,
    SUM(invoices.amount) AS totaal_bedrag
FROM users
INNER JOIN invoices ON users.id = invoices.user_id
GROUP BY users.id
HAVING totaal_bedrag > 100;
