CREATE TABLE IF NOT EXISTS products (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, category TEXT NOT NULL CHECK(category IN ('meat','egg','fancy')),
 description TEXT NOT NULL DEFAULT '', image TEXT, price_kg REAL, price_piece REAL, stock INTEGER NOT NULL DEFAULT 0,
 available INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS orders (
 id TEXT PRIMARY KEY, customer_name TEXT NOT NULL, phone TEXT NOT NULL, address TEXT NOT NULL, details TEXT NOT NULL DEFAULT '',
 status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending','Confirmed','Processing','Delivered','Cancelled')),
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS admin_sessions (
 token_hash TEXT PRIMARY KEY, expires_at INTEGER NOT NULL, created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_orders_created ON orders(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_sessions_expiry ON admin_sessions(expires_at);

INSERT OR IGNORE INTO products(id,name,category,description,stock,available) VALUES
('chicken-01','ব্রয়লার','meat','',0,1),('chicken-02','সোনালি','meat','',0,1),('chicken-03','সোনালি ক্লাসিক','meat','',0,1),('chicken-04','সোনালি হাইব্রিড','meat','',0,1),('chicken-05','টাইগার','meat','',0,1),('chicken-06','কালার বার্ড / কক মুরগি','meat','',0,1),('chicken-07','পাকিস্তানি / কক','meat','',0,1),('chicken-08','লেয়ার','egg','',0,1),('chicken-09','ফাউমি','egg','',0,1),('chicken-10','হোয়াইট লেগহর্ন','egg','',0,1),('chicken-11','দেশি মুরগি','fancy','',0,1),('chicken-12','আসিল','fancy','',0,1),('chicken-13','বন মুরগি','fancy','',0,1),('chicken-14','সিল্কি','fancy','',0,1),('chicken-15','ব্রাহ্মা','fancy','',0,1),('chicken-16','কোচিন','fancy','',0,1),('chicken-17','অস্ট্রালর্প','fancy','',0,1),('chicken-18','রোড আইল্যান্ড রেড (RIR)','fancy','',0,1),('chicken-19','সাসেক্স','fancy','',0,1);
