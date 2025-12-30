-- Update decrement_inventory function to target JSONB stock in product_variants
-- This function is triggered by INSERT on order_items

CREATE OR REPLACE FUNCTION decrement_inventory()
RETURNS TRIGGER AS $$
BEGIN
  -- Update stock inside the attributes JSONB column of product_variants
  -- This is where the frontend currently reads the "disponible" stock from
  UPDATE public.product_variants
  SET attributes = jsonb_set(
    attributes, 
    '{stock}', 
    (COALESCE((attributes->>'stock')::int, 0) - NEW.quantity)::text::jsonb
  )
  WHERE id = NEW.variant_id;
  
  -- Keep the legacy inventory table update just in case
  UPDATE public.inventory
  SET quantity = quantity - NEW.quantity
  WHERE variant_id = NEW.variant_id;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
