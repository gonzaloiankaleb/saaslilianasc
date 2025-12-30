-- Fix customers RLS policies with explicit role grants

-- Drop existing policies
DROP POLICY IF EXISTS "Public Select Customers" ON customers;
DROP POLICY IF EXISTS "Public Insert Customers" ON customers;
DROP POLICY IF EXISTS "Public Update Customers" ON customers;

-- Recreate with explicit role grants for anon and authenticated users
CREATE POLICY "Public Select Customers" 
ON customers FOR SELECT 
TO anon, authenticated
USING (true);

CREATE POLICY "Public Insert Customers" 
ON customers FOR INSERT 
TO anon, authenticated
WITH CHECK (true);

CREATE POLICY "Public Update Customers" 
ON customers FOR UPDATE 
TO anon, authenticated
USING (true)
WITH CHECK (true);
