# Mis finanzas

## 1. Base de datos (Supabase)
1. Cree un proyecto en https://supabase.com
2. En **SQL Editor**, pegue `schema.sql` y ejecútelo.
3. Copie la URL del proyecto y la clave pública en `config.js`.

## 2. Publicar (GitHub Pages)
1. Cree un repositorio en GitHub y suba `index.html`, `config.js`, `schema.sql` y `README.md`.
2. En **Settings > Pages**, elija *Deploy from a branch*, rama `main`, carpeta raíz.
3. En Supabase, **Authentication > URL Configuration**, ponga la dirección de Pages como *Site URL* y en *Redirect URLs*.

## 3. Correos
El correo incluido en Supabase es muy limitado y no sirve para usuarios externos.
Configure un SMTP propio en Authentication (recomendado). Para pruebas puede desactivar *Confirm email*,
pero "Olvidé mi contraseña" seguirá necesitando SMTP.

## 4. Hacerse administrador
Regístrese en su app y luego ejecute en SQL Editor:

    update public.profiles set is_admin = true where email = 'SU_CORREO';

## 5. Pruebas antes de invitar gente
- Cree dos cuentas: ninguna debe ver datos de la otra.
- Solo la cuenta admin debe ver el menú "Usuarios".
