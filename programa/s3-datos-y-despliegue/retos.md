# Retos · Sesión 3 · Supabase y Vercel

**Capas del ciclo:** 3 · Datos · 7 · Desplegar
**Entregable de la sesión:** producto con login y datos protegidos, publicado en una URL de Vercel

---

### R0 · Lee tu base de datos con el MCP de Supabase `[a]`
**Practicas:** conectar el mentor a Supabase para consultar sin copiar y pegar.
1. En Claude Code o Codex, agrega el servidor MCP de Supabase con la URL de tu proyecto y la llave pública (`anon`).
2. Pide: "Muéstrame las tablas de mi proyecto y qué guarda cada una".
3. Escribe en tu bitácora qué tablas viste y qué te sorprendió.

**Evidencia:** la lista de tablas que devolvió el mentor.
**Aprendes:** el mentor lee tu base con los mismos permisos que la página pública.

No uses aquí la llave de servicio: da acceso total a la base y no hace falta para consultar.

### R1 · Diseñar las tablas en papel `[a]`
**Practicas:** pensar en datos antes de crearlos.
1. Dibuja las tablas de tu producto: nombre, columnas, tipos.
2. Marca la llave primaria de cada una.
3. Dibuja las relaciones (quién apunta a quién).
4. Marca qué columna dice **de quién** es cada fila.

**Evidencia:** la foto del dibujo y la lista de tablas.

### R2 · Tu primera migración `[b]`

No uses `supabase start`: levanta contenedores y no hace falta aquí. El flujo es `supabase link`,
`supabase migration new` y `supabase db push`.
**Practicas:** cambiar la base de datos de forma versionada.
1. Crea la migración con el CLI de Supabase (el mentor te da el comando exacto).
2. Revisa el SQL generado: ¿qué crea?
3. Aplícala y compruébala en el panel de Supabase.
4. Haz commit del archivo de migración.

**Evidencia:** el archivo de migración y la tabla visible en Supabase.

### R3 · Datos de prueba con sentido `[b]`
**Practicas:** poblar sin datos reales.
1. Genera 10 filas inventadas que representen casos distintos (uno normal, uno vacío, uno extremo).
2. Cárgalas.
3. Cuenta cuántas hay con una consulta.

**Evidencia:** la consulta y el resultado.
**Regla:** ni un solo nombre, correo o matrícula real.

### R4 · Activar y probar Row Level Security `[c]`
**Practicas:** que cada quien vea solo lo suyo.
1. Activa RLS en tu tabla principal.
2. Crea la política: `auth.uid() = user_id`.
3. Entra con el usuario A y cuenta las filas que ve.
4. Entra con el usuario B y cuenta otra vez.
5. Si los números no son distintos, algo está mal: avisa al mentor.

**Evidencia:** dos capturas con dos usuarios distintos y el número de filas de cada uno.
**Esta es la prueba más importante de la sesión.**

### R5 · Publicar en Vercel `[b]`
**Practicas:** que tu producto viva fuera de tu laptop.
1. Conecta el repo a Vercel.
2. Configura las variables de entorno (Settings → Environment Variables).
3. Despliega `main` y abre la URL pública.
4. Prueba el login desde otra computadora o en incógnito.

**Evidencia:** la URL pública y una captura del login funcionando.

### R6 · Un preview por pull request `[b]`
**Practicas:** revisar antes de publicar.
1. Abre una rama con un cambio pequeño.
2. Haz push y abre el PR.
3. Espera el comentario de Vercel con la URL de preview.
4. Compárala con producción: ¿qué cambió?

**Evidencia:** la URL del preview y el enlace del PR.

### R7 · Rollback de práctica `[c]`
**Practicas:** saber regresar.
1. En Vercel → Deployments, elige un despliegue anterior.
2. Ejecuta "Promote to Production" (o "Rollback").
3. Comprueba que la URL cambió.
4. Vuelve a promover el más reciente.

**Evidencia:** captura de los dos despliegues promovidos.
