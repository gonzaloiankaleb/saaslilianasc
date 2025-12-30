-- Make NOT NULL columns nullable in orders table
-- The API uses different field names (total_amount instead of total/subtotal)

ALTER TABLE orders 
ALTER COLUMN subtotal DROP NOT NULL,
ALTER COLUMN total DROP NOT NULL,
ALTER COLUMN shipping_address DROP NOT NULL,
ALTER COLUMN tax DROP NOT NULL,
ALTER COLUMN shipping_cost DROP NOT NULL;
