PRAGMA foreign_keys=ON;
CREATE TABLE resources(id TEXT PRIMARY KEY,name TEXT NOT NULL,unit TEXT NOT NULL,min_units INTEGER NOT NULL);

CREATE TABLE tariffs(resource_id TEXT NOT NULL REFERENCES resources(id),day_type TEXT NOT NULL CHECK(day_type IN ('weekday','weekend')),amount INTEGER NOT NULL CHECK(amount>0),PRIMARY KEY(resource_id,day_type));

CREATE TABLE tariff_days(date TEXT PRIMARY KEY,day_type TEXT NOT NULL CHECK(day_type IN ('weekday','weekend')));

CREATE TABLE admins(id INTEGER PRIMARY KEY,login TEXT UNIQUE NOT NULL,salt TEXT NOT NULL,password_hash TEXT NOT NULL);

CREATE TABLE sessions(id TEXT PRIMARY KEY,admin_id INTEGER NOT NULL REFERENCES admins(id),csrf TEXT NOT NULL,expires_at INTEGER NOT NULL);

CREATE TABLE requests(id INTEGER PRIMARY KEY,reference TEXT NOT NULL UNIQUE,idempotency_key TEXT NOT NULL UNIQUE,payload_hash TEXT NOT NULL,guest_name TEXT NOT NULL,contact TEXT NOT NULL,guests INTEGER NOT NULL,status TEXT NOT NULL CHECK(status IN ('pending','confirmed','rejected','cancelled')),total INTEGER NOT NULL,deposit INTEGER NOT NULL,comment TEXT NOT NULL,decision_note TEXT NOT NULL DEFAULT '',created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,processed_by INTEGER REFERENCES admins(id));

CREATE TABLE request_items(id INTEGER PRIMARY KEY,request_id INTEGER NOT NULL REFERENCES requests(id) ON DELETE CASCADE,resource_id TEXT NOT NULL REFERENCES resources(id),starts_at TEXT NOT NULL,ends_at TEXT NOT NULL,amount INTEGER NOT NULL,breakdown TEXT NOT NULL);

CREATE INDEX items_resource_period ON request_items(resource_id,starts_at,ends_at);

CREATE INDEX requests_state ON requests(status,created_at);

CREATE TABLE audit_events(id INTEGER PRIMARY KEY,request_id INTEGER REFERENCES requests(id),admin_id INTEGER REFERENCES admins(id),action TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);