-- All Cards Print D1 schema
CREATE TABLE IF NOT EXISTS users(
 id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, mobile TEXT UNIQUE NOT NULL, email TEXT,
 pass_hash TEXT NOT NULL, salt TEXT NOT NULL, role TEXT DEFAULT 'retailer', is_admin INTEGER DEFAULT 0,
 wallet INTEGER DEFAULT 0, created_at TEXT);
CREATE TABLE IF NOT EXISTS sessions(token TEXT PRIMARY KEY, user_id INTEGER, created_at TEXT);
CREATE TABLE IF NOT EXISTS ledger(
 id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER, amount INTEGER, balance_after INTEGER,
 type TEXT, note TEXT, ref TEXT, created_at TEXT);
CREATE TABLE IF NOT EXISTS recharges(
 id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER, amount INTEGER, method TEXT,
 status TEXT DEFAULT 'pending', razorpay_order_id TEXT, utr TEXT, created_at TEXT);
CREATE TABLE IF NOT EXISTS jobs(
 id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER, service TEXT, size TEXT DEFAULT 'PVC',
 copies INTEGER DEFAULT 1, amount INTEGER, status TEXT DEFAULT 'ready',
 front_name TEXT, front_base64 TEXT, back_name TEXT, back_base64 TEXT,
 farmer_json TEXT, created_at TEXT);
CREATE TABLE IF NOT EXISTS tickets(
 id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER, subject TEXT, message TEXT,
 status TEXT DEFAULT 'open', created_at TEXT);
CREATE TABLE IF NOT EXISTS settings(key TEXT PRIMARY KEY, value TEXT);
INSERT OR IGNORE INTO settings(key,value) VALUES
 ('pvc_price','60'),('pvc_back_extra','20'),('a4_price','30'),('photo46_price','40'),
 ('farmer_price','30'),('distributor_discount','20'),('welcome_bonus','100'),
 ('owner_whatsapp','7309737309'),('owner_upi','vsatishyadav7309-2@oksbi');
