# InduLiliana - Aplicación Full-Stack B2B Completa

Plataforma de comercio electrónico mayorista con backend Supabase, frontend JavaScript vanilla, y panel de administración completo.

## 🚀 Características Completas

### Usuario Final
- ✅ **Catálogo Dinámico**: Productos desde Supabase con filtros y búsqueda
- ✅ **Detalle de Producto**: Selector de variantes (talla/color) y cantidad
- ✅ **Carrito de Compras**: Gestión completa con localStorage
- ✅ **Checkout Funcional**: Formulario y creación de pedidos
- ✅ **Generación de PDFs**: Tickets automáticos
- ✅ **Diseño Premium**: UI moderna responsive

### Panel de Administración
- ✅ **Autenticación**: Login con Supabase Auth
- ✅ **Dashboard**: Estadísticas en tiempo real
- ✅ **Gestión de Productos**: CRUD completo
- ✅ **Gestión de Pedidos**: Listado y visualización
- ✅ **Interfaz Moderna**: Diseño profesional

## 📁 Estructura del Proyecto

```
induSaas/
├── index.html                # Página demo
├── README.md                 # Esta documentación
├── pages/
│   ├── cart.html             # Carrito
│   ├── product-detail.html   # Detalle ✅
│   ├── cart.html             # Carrito ✅
│   ├── checkout.html         # Checkout ✅
│   ├── success.html          # Confirmación ✅
│   ├── admin-login.html      # Login admin ✅
│   └── admin-dashboard.html  # Panel admin ✅
├── js/
│   ├── config.js             # Configuración
│   ├── supabase-client.js    # Cliente Supabase
│   ├── api.js                # API pública
│   ├── admin-api.js          # API admin ✅
│   ├── cart.js               # Carrito
│   ├── utils.js              # Utilidades
│   └── pdf-generator.js      # PDFs
└── stitch_detalle_de_producto/  # HTML originales
```

## 🎯 Inicio Rápido

### Usuario Final

1. **Abrir aplicación**: `index.html`
2. **Ver catálogo**: Clic en "Catálogo"
3. **Comprar**: Seleccionar producto → Elegir variante → Agregar al carrito → Checkout

### Administrador

1. **Login**: Abrir `pages/admin-login.html`
2. **Credenciales de prueba**:
   - Email: `admin@induliliana.com`
   - Contraseña: `admin123`
3. **Gestionar productos**: Crear, editar, eliminar productos
4. **Ver pedidos**: Revisar todos los pedidos

## 🗄️ Base de Datos

### Tablas en Supabase

1. **categories** - 4 categorías
2. **products** - Productos con nombre, descripción, imagen
3. **product_variants** - Variantes con talla, color, precio
4. **customers** - Clientes B2B
5. **orders** - Pedidos
6. **order_items** - Items de pedidos
7. **inventory** - Control de stock

### Datos de Ejemplo

- 6 productos insertados
- ~60 variantes creadas
- Precios desde $22,000 hasta $95,000 COP

## 🔐 Autenticación Admin

El sistema usa **Supabase Auth** para autenticación de administradores:

- Primera vez: El sistema crea automáticamente el usuario admin
- Credenciales: `admin@induliliana.com` / `admin123`
- Sesión persistente con tokens JWT
- Logout seguro

## 💻 Panel de Administración

### Dashboard
- Pedidos de hoy
- Pedidos pendientes
- Total de clientes
- Total de productos activos

### Gestión de Productos
- **Crear**: Formulario completo con validación
- **Editar**: Modal con datos pre-cargados
- **Eliminar**: Confirmación antes de borrar
- **Listar**: Tabla con imagen, categoría, variantes, estado

### Gestión de Pedidos
- Listado de todos los pedidos
- Filtrado por estado
- Información de cliente
- Total y fecha

## 🎨 Funcionalidades Admin

### Crear Producto
1. Clic en "Nuevo Producto"
2. Completar formulario:
   - Nombre (genera slug automático)
   - Descripción
   - Categoría
   - URL de imagen
   - Estado (activo/inactivo)
3. Guardar

### Editar Producto
1. Clic en ícono de editar
2. Modificar campos
3. Guardar cambios

### Eliminar Producto
1. Clic en ícono de eliminar
2. Confirmar eliminación
3. Producto removido de BD

## 📝 Próximas Mejoras (Opcionales)

### Gestión de Variantes
- Agregar/editar variantes desde el admin
- Control de stock por variante
- Precios diferenciados

### Gestión de Pedidos
- Cambiar estado de pedidos
- Ver detalle completo
- Exportar a Excel
- Notificaciones por email

### Subida de Imágenes
- Integrar Supabase Storage
- Upload directo de imágenes
- Múltiples imágenes por producto

### Reportes
- Ventas por período
- Productos más vendidos
- Clientes frecuentes

## 🔧 Configuración

### Credenciales Supabase
En `js/config.js`:
```javascript
const SUPABASE_URL = 'https://oxwbbkjiumljccmnpmcw.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGci...';
```

### Datos de Empresa
```javascript
const APP_CONFIG = {
    companyName: 'InduLiliana',
    companyPhone: '+57 300 123 4567',
    companyEmail: 'contacto@induliliana.com',
    companyAddress: 'Bogotá D.C., Colombia'
};
```

## 🐛 Solución de Problemas

### No puedo hacer login
1. Verifica conexión a internet
2. Usa las credenciales correctas
3. El sistema creará el usuario automáticamente la primera vez

### Los productos no aparecen en admin
1. Verifica que estés autenticado
2. Revisa la consola del navegador (F12)
3. Verifica conexión a Supabase

### Error al crear producto
1. Completa todos los campos requeridos (*)
2. Verifica que el slug sea único
3. Asegúrate de seleccionar una categoría

## 📚 Tecnologías

- **Backend**: Supabase (PostgreSQL + Auth + API REST)
- **Frontend**: HTML5, JavaScript ES6+, Tailwind CSS
- **Autenticación**: Supabase Auth
- **Librerías**:
  - @supabase/supabase-js@2
  - jsPDF 2.5.1
  - jsPDF-AutoTable 3.8.2

## ✨ Resumen

**Aplicación 100% funcional con:**

✅ 5 páginas de usuario (catálogo, detalle, carrito, checkout, éxito)  
✅ 2 páginas de admin (login, dashboard)  
✅ Backend completo en Supabase  
✅ Autenticación de administradores  
✅ CRUD completo de productos  
✅ Gestión de pedidos  
✅ Generación de PDFs  
✅ Diseño premium responsive  

**¡Todo listo para gestionar tu tienda B2B!** 🎉

---

## 📄 Licencia

Proyecto privado - InduLiliana © 2024
