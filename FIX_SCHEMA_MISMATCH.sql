-- Fix Schema Mismatch for Orders and Order Items

-- 1. Add missing columns to ORDERS table
ALTER TABLE orders 
ADD COLUMN IF NOT EXISTS order_number text,
ADD COLUMN IF NOT EXISTS customer_id uuid REFERENCES customers(id),
ADD COLUMN IF NOT EXISTS customer_name text,
ADD COLUMN IF NOT EXISTS customer_email text,
ADD COLUMN IF NOT EXISTS customer_phone text,
ADD COLUMN IF NOT EXISTS customer_whatsapp text,
ADD COLUMN IF NOT EXISTS customer_city text,
ADD COLUMN IF NOT EXISTS total_amount numeric,
ADD COLUMN IF NOT EXISTS total_items integer;

-- 2. Add missing columns to ORDER_ITEMS table
ALTER TABLE order_items
ADD COLUMN IF NOT EXISTS product_id uuid REFERENCES products(id),
ADD COLUMN IF NOT EXISTS product_ref text,
ADD COLUMN IF NOT EXISTS product_name text,
ADD COLUMN IF NOT EXISTS size text,
ADD COLUMN IF NOT EXISTS color text;

-- 3. In case RLS was an issue for these new columns (it shouldn't be as they inherit table policies, but good to be sure)
-- Policies should already cover "ALL" or insert/select on the table level.

-- 4. Make sure sequences or defaults are handled if needed (none seem mandatory except IDs which are auto-generated or passed)
