-- Enable RLS and add policies for public checkout process

-- 1. Customers Table
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;

-- Allow public read/insert/update for customers (needed for checkout upsert)
DROP POLICY IF EXISTS "Public Select Customers" ON customers;
CREATE POLICY "Public Select Customers" ON customers FOR SELECT USING (true);

DROP POLICY IF EXISTS "Public Insert Customers" ON customers;
CREATE POLICY "Public Insert Customers" ON customers FOR INSERT WITH CHECK (true);

DROP POLICY IF EXISTS "Public Update Customers" ON customers;
CREATE POLICY "Public Update Customers" ON customers FOR UPDATE USING (true);


-- 2. Orders Table
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- Allow public insert for orders
DROP POLICY IF EXISTS "Public Insert Orders" ON orders;
CREATE POLICY "Public Insert Orders" ON orders FOR INSERT WITH CHECK (true);

-- Allow public select for order verification (optional, but good for success page if needed)
DROP POLICY IF EXISTS "Public Select Orders" ON orders;
CREATE POLICY "Public Select Orders" ON orders FOR SELECT USING (true);


-- 3. Order Items Table
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- Allow public insert for order items
DROP POLICY IF EXISTS "Public Insert Order Items" ON order_items;
CREATE POLICY "Public Insert Order Items" ON order_items FOR INSERT WITH CHECK (true);

-- Allow public select for order items (optional)
DROP POLICY IF EXISTS "Public Select Order Items" ON order_items;
CREATE POLICY "Public Select Order Items" ON order_items FOR SELECT USING (true);
