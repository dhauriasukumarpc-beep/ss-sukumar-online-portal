-- SS SUKUMAR Online Portal - optional Cloudflare D1 starter schema.
-- No customer personal data is stored by the starter Worker.
-- If you later add customer records, implement authentication, authorization,
-- retention rules, and secure handling before storing sensitive information.

CREATE TABLE IF NOT EXISTS service_categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE,
  display_order INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS services (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category_id INTEGER NOT NULL,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
  display_order INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (category_id) REFERENCES service_categories(id)
);

CREATE INDEX IF NOT EXISTS idx_services_category
  ON services(category_id, display_order);

INSERT OR IGNORE INTO service_categories (name, display_order) VALUES
  ('Identity & Documents', 1),
  ('Online Applications', 2),
  ('Tickets & Bookings', 3);

INSERT INTO services (category_id, name, description, display_order)
SELECT id, 'PAN Card Services', 'New application and correction assistance', 1
FROM service_categories WHERE name = 'Identity & Documents'
AND NOT EXISTS (SELECT 1 FROM services WHERE name = 'PAN Card Services');

INSERT INTO services (category_id, name, description, display_order)
SELECT id, 'Aadhaar Services', 'Guidance for permitted Aadhaar-related services', 2
FROM service_categories WHERE name = 'Identity & Documents'
AND NOT EXISTS (SELECT 1 FROM services WHERE name = 'Aadhaar Services');

INSERT INTO services (category_id, name, description, display_order)
SELECT id, 'Government Forms', 'Online form-filling assistance', 1
FROM service_categories WHERE name = 'Online Applications'
AND NOT EXISTS (SELECT 1 FROM services WHERE name = 'Government Forms');

INSERT INTO services (category_id, name, description, display_order)
SELECT id, 'Train Ticket Guidance', 'Help finding official booking channels', 1
FROM service_categories WHERE name = 'Tickets & Bookings'
AND NOT EXISTS (SELECT 1 FROM services WHERE name = 'Train Ticket Guidance');
