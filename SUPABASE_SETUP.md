# Configuración de Supabase para MiKaja

## 1. Crear la base de datos

1. Abre tu proyecto: https://supabase.com/dashboard/project/pxbadxopebddhrzpfyxv
2. Entra a **SQL Editor** y crea una consulta nueva.
3. Abre `supabase/schema.sql` de este repositorio, copia todo su contenido y ejecútalo.
4. Comprueba que aparezcan las tablas `businesses`, `profiles` y `business_data`.

El esquema aplica Row Level Security (RLS). Cada usuario autenticado solo puede leer los datos de la bodega que está vinculada a su perfil. Las escrituras pasan por funciones que identifican la bodega desde la sesión; no se acepta un identificador de bodega enviado por el navegador.

## 2. Crear una cuenta para una bodega

Por cada bodega:

1. En Supabase, abre **Authentication > Users > Add user**.
2. Crea el usuario con el correo y una contraseña temporal segura. No compartas la contraseña por este repositorio.
3. Copia el UUID del usuario creado.
4. En SQL Editor, ejecuta este bloque reemplazando los dos valores:

```sql
with new_business as (
  insert into public.businesses (name)
  values ('Nombre de la bodega')
  returning id
)
insert into public.profiles (user_id, business_id, role)
select
  'PEGA-AQUI-EL-UUID-DEL-USUARIO'::uuid,
  id,
  'admin'
from new_business;
```

La fila de datos se crea automáticamente al guardar por primera vez desde MiKaja. Cada usuario queda vinculado a una sola bodega.

## 3. Datos de conexión del navegador

Para conectar el sitio estático se usan:

- Project URL: `https://pxbadxopebddhrzpfyxv.supabase.co`
- Publishable key: la clave pública del proyecto.

La publishable key puede estar en el HTML público; las políticas RLS son la protección real. **Nunca** coloques una `service_role`, secret key o contraseña de base de datos en GitHub, HTML o JavaScript del navegador.

## 4. Publicación gratis

La opción sencilla es GitHub Pages:

1. Mantén `index.html` en la raíz de la rama `main`.
2. En GitHub abre **Settings > Pages**.
3. En **Build and deployment**, elige **Deploy from a branch**.
4. Selecciona la rama `main` y la carpeta `/(root)`, y guarda.
5. Tu web estará disponible en `https://neganebulus53.github.io/LAFA-s-projects-/`.

GitHub Pages aloja gratis la parte visual estática. Supabase ofrece un nivel gratuito para la base de datos y autenticación, sujeto a sus límites y políticas vigentes. Revisa el uso y los límites en el panel de Supabase.

## Estado de esta entrega

- La interfaz web ya usa Supabase Auth para iniciar y cerrar sesión.
- Los datos de productos y movimientos se leen y guardan mediante las funciones seguras del esquema.
- `index.html` y `mikaja.html` están sincronizados.
- El esquema está en `supabase/schema.sql`.

**Pendiente antes de usarla:** ejecutar el SQL, crear al menos una cuenta en Authentication, vincularla a una bodega siguiendo el paso 2 y probar con dos cuentas que los datos estén separados. Hasta completar esas verificaciones, no cargues información real de clientes ni dinero.
