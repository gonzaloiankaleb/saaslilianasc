-- Habilitar lectura pública para la tabla categories
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public Read Categories"
ON categories FOR SELECT
TO anon, authenticated
USING (true);

-- Habilitar lectura pública para la tabla products
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public Read Products"
ON products FOR SELECT
TO anon, authenticated
USING (true);

-- Habilitar lectura pública para la tabla product_variants
ALTER TABLE product_variants ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public Read Variants"
ON product_variants FOR SELECT
TO anon, authenticated
USING (true);

-- Verificar que funcionen
-- Si ya existen políticas con el mismo nombre, bórralas primero:
-- DROP POLICY IF EXISTS "Public Read Categories" ON categories;
-- DROP POLICY IF EXISTS "Public Read Products" ON products;
-- DROP POLICY IF EXISTS "Public Read Variants" ON product_variants;
