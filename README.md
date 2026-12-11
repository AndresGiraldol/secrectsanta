# Secret Santa en familia

Lista de regalos para el amigo secreto de la familia. Se usa desde el celular y nadie tiene que iniciar sesión: abres el enlace, tocas tu nombre, escribes tus regalos y tocas **Guardar mi lista**.

**Enlace:** https://andresgiraldol.github.io/secrectsanta/

## Archivos
- `index.html`: la página.
- `config.js`: la URL y la clave anon de Supabase.
- `supabase/migrations/`: los cambios de la base de datos. Supabase los aplica solo al subirlos a `main` (integración de GitHub).
  - `..._setup.sql`: tablas, participantes y reglas de seguridad.
  - `..._links_y_fotos.sql`: links y fotos opcionales y la carpeta `regalos` de Supabase Storage.
  Para un cambio nuevo, agrega otro archivo con fecha y hora más recientes en el nombre.

## Cambios
- **Fecha, presupuesto o lugar:** Supabase → Table Editor → `santa_settings`.
- **Agregar o quitar a alguien:** Supabase → Table Editor → `santa_lists` (el `id` en minúsculas con guiones, p. ej. `tia-marta`).

Cualquiera con el enlace puede ver todas las listas y cambiar los regalos. No puede crear ni borrar personas, cambiar nombres ni tocar los datos del intercambio.
