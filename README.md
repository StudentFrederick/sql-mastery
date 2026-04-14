# SQL Mastery - LexiGuard Database

Leerproject voor SQL met SQLite. Bevat een database met gebruikers en facturen.

## Database Schema

### users
```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TEXT DEFAULT (datetime('now'))
);
```

### invoices
```sql
CREATE TABLE invoices (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date TEXT NOT NULL,
    created_at TEXT DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

## Voorbeeldqueries

### Alle gebruikers ophalen
```sql
SELECT * FROM users;
```

### Facturen met gebruikersnaam (INNER JOIN)
```sql
SELECT users.username, invoices.amount, invoices.due_date
FROM users
INNER JOIN invoices ON users.id = invoices.user_id;
```

### Alle gebruikers inclusief zonder facturen (LEFT JOIN)
```sql
SELECT users.username, invoices.amount, invoices.due_date
FROM users
LEFT JOIN invoices ON users.id = invoices.user_id;
```

### Totaal per gebruiker (GROUP BY)
```sql
SELECT 
    users.username,
    COUNT(invoices.id) AS aantal_facturen,
    COALESCE(SUM(invoices.amount), 0) AS totaal_bedrag
FROM users
LEFT JOIN invoices ON users.id = invoices.user_id
GROUP BY users.id;
```

### Gebruikers met meer dan 100 euro aan facturen (HAVING)
```sql
SELECT 
    users.username,
    SUM(invoices.amount) AS totaal_bedrag
FROM users
INNER JOIN invoices ON users.id = invoices.user_id
GROUP BY users.id
HAVING totaal_bedrag > 100;
```

### Zoeken met wildcards (LIKE)
```sql
SELECT * FROM users WHERE username LIKE 'j%';
```

## Geleerde concepten

- `CREATE TABLE`, `INSERT INTO`, `SELECT`
- `PRIMARY KEY`, `FOREIGN KEY`, `AUTOINCREMENT`
- `NOT NULL`, `UNIQUE`, `DEFAULT`
- `INNER JOIN` vs `LEFT JOIN`
- `GROUP BY`, `HAVING`
- Aggregatiefuncties: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `LIKE` met wildcards (`%`)
- `COALESCE` voor NULL-afhandeling
- Waarom `DECIMAL` gebruiken voor geldbedragen

## Tech

- SQLite 3
- Database: `lexiguard.db`
