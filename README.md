# Secret Santa en familia

Lista de regalos para el amigo secreto de la familia. Se usa desde el celular y nadie tiene que iniciar sesión: abres el enlace, tocas tu nombre, escribes tus regalos y tocas **Guardar mi lista**.

**Enlace:** https://andresgiraldol.github.io/secrectsanta/

## Archivos
- `index.html`: la página.
- `config.js`: la URL y la clave anon de Supabase.
- `setup.sql`: crea las tablas, los participantes y las reglas de seguridad (se corre una vez en el SQL Editor de Supabase).
- `migracion-links-fotos.sql`: agrega links y fotos opcionales a cada regalo y la carpeta `regalos` de Supabase Storage (se corre una vez, después de `setup.sql`).

## Cambios
- **Fecha, presupuesto o lugar:** Supabase → Table Editor → `santa_settings`.
- **Agregar o quitar a alguien:** Supabase → Table Editor → `santa_lists` (el `id` en minúsculas con guiones, p. ej. `tia-marta`).

Cualquiera con el enlace puede ver todas las listas y cambiar los regalos. No puede crear ni borrar personas, cambiar nombres ni tocar los datos del intercambio.
