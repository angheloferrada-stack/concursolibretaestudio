# Huilén · Libreta de estudio

App para mi **conjunto folclórico**, hecha para el concurso de Supabase.

## El problema

Los videos de los ensayos y presentaciones se suben al grupo de WhatsApp del conjunto. Con el tiempo se pierden entre cientos de mensajes, hay que bajar por el chat para encontrarlos y nadie sabe bien dónde quedó el video de cada baile.

## La solución

Una libreta de estudio donde **todo queda organizado, guardado y a mano**:

- **Organizar:** cada baile vive en el lugar del mapa al que pertenece (país y zona o estado), agrupado por cuadro.
- **Almacenar:** los videos, audios y fotos se guardan en Supabase Storage y no se pierden con el tiempo.
- **Visualizar de forma dinámica:** un mapa dibujado donde se toca un país y se hace zoom. México muestra sus estados, Chile se divide en Norte, Centro, Sur y Rapa Nui, y los demás países abren su lista de bailes directo.
- **Practicar en casa:** cada baile tiene sus audios para escuchar y repasar los pasos, además de los videos de ensayo y de presentación, la letra y su traducción.

## Cómo funciona

- **Bailes:** ficha con descripción, videos, audios, fotos, letra y traducción.
- **Rol admin:** quienes tienen el código pueden agregar, editar y subir archivos. El resto solo mira y practica. No hay cuentas de usuario.
- **Tiempo real:** si un admin sube algo, todos lo ven al instante.
- **Instalable:** se puede instalar como app en el celular (PWA).

## Hecha con

- **Supabase Database:** guarda los bailes y la lista de archivos.
- **Supabase Storage:** guarda los videos, audios y fotos.
- **Supabase Realtime:** actualiza la app al instante en todos los dispositivos.
- HTML, CSS y JavaScript puros, sin frameworks. El mapa está dibujado en SVG a partir de datos de Natural Earth.

## Puesta en marcha

1. Crea un proyecto en Supabase y ejecuta `supabase/schema.sql` en el SQL Editor.
2. Pega la URL y la anon key en `config.js`.
3. Publica con GitHub Pages (Settings → Pages → rama `main`, carpeta raíz).

El código admin por defecto es `huilen`. Se cambia en la tabla `app_config`.
