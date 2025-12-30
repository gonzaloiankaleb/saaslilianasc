# Solución: Error de Subida de Imágenes

## Problema
Error: `StorageApiError: new row violates row-level security policy`

![Error de subida](file:///C:/Users/Gonzalo/.gemini/antigravity/brain/1de29e6f-deed-455d-8d6b-184b17d5149a/uploaded_image_1765920992063.png)

## Solución Rápida

### Opción 1: Deshabilitar RLS en el Bucket (Más Simple)

1. Ve a Supabase Dashboard: https://supabase.com/dashboard/project/oxwbbkjiumljccmnpmcw/storage/buckets

2. Encuentra el bucket `product-images`

3. Clic en los 3 puntos (⋮) → **Edit bucket**

4. **Desmarcar** "Enable RLS" o marcar "Public bucket"

5. Guardar

### Opción 2: Crear Políticas RLS (Más Seguro)

Si prefieres mantener RLS activo, ejecuta este SQL en el SQL Editor de Supabase:

```sql
-- Política para permitir subida a usuarios autenticados
CREATE POLICY "Authenticated users can upload"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'product-images');

-- Política para lectura pública
CREATE POLICY "Public read access"
ON storage.objects
FOR SELECT
TO public
USING (bucket_id = 'product-images');

-- Política para actualizar (autenticados)
CREATE POLICY "Authenticated users can update"
ON storage.objects
FOR UPDATE
TO authenticated
USING (bucket_id = 'product-images');

-- Política para eliminar (autenticados)
CREATE POLICY "Authenticated users can delete"
ON storage.objects
FOR DELETE
TO authenticated
USING (bucket_id = 'product-images');
```

### Opción 3: Bucket Completamente Público (Sin RLS)

Si quieres que cualquiera pueda subir (no recomendado para producción):

```sql
-- Política de inserción pública
CREATE POLICY "Public upload"
ON storage.objects
FOR INSERT
TO public
WITH CHECK (bucket_id = 'product-images');
```

## Verificación

Después de aplicar cualquiera de estas soluciones:

1. Recarga la página del admin
2. Intenta subir una imagen nuevamente
3. Debería funcionar sin errores

## Recomendación

Para tu caso (admin autenticado), usa la **Opción 2** que permite:
- ✅ Solo usuarios autenticados pueden subir
- ✅ Todos pueden ver las imágenes (público)
- ✅ Más seguro que acceso público total
