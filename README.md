# Huilén · Libreta de estudio

PWA de bailes del conjunto folclórico Huilén. Hecha con **Supabase** (base de datos + Storage + Realtime).

- **Bailes** agrupados por país, con buscador.
- **Mapa dibujado** con zoom por país: México por estados, Chile en Norte / Centro / Sur / Rapa Nui, el resto lista sus bailes directo.
- **Videos, audios y fotos** guardados en Supabase Storage; links de YouTube/Drive también.
- **Rol admin** (código) para agregar, editar y subir archivos. Sin cuentas de usuario.
- **Tiempo real**: si un admin sube algo, todos lo ven al instante.
- **Instalable** como app (PWA).

## Puesta en marcha
1. Crea un proyecto en Supabase y ejecuta `supabase/schema.sql` en el SQL Editor.
2. Pega la URL y la anon key en `config.js`.
3. Publica con GitHub Pages (Settings → Pages → rama `main`, carpeta raíz).

Código admin por defecto: `huilen` (cámbialo en la tabla `app_config`).
