# Retos · Sesión 4 · IA, operación y Demo Day

**Capas del ciclo:** 6 · Función de IA · 8 · Operar y medir · 7 · Desplegar
**Entregable de la sesión:** producto en producción, un rollback ejecutado y la demo del Demo Day

---

### R0 · Reactiva tu proyecto en Supabase `[a]`
**Practicas:** que el producto vuelva a estar en línea antes de la sesión.
1. Entra al panel de Supabase y mira si el proyecto dice "Paused".
2. Si está pausado, presiona Restore y espera a que termine.
3. Abre tu URL de Vercel y confirma que el login funciona.

**Evidencia:** captura del proyecto activo y de la URL abierta.
**Aprendes:** el plan gratuito duerme los proyectos a los 7 días sin actividad.

### R0b · ¿Tu producto usa IA, regla o las dos? `[a]`
**Practicas:** confirmar la decisión antes de escribir código.
1. Abre tu PRD y busca la sección 8.
2. Si dice regla: escribe los pasos de la regla como una lista numerada y prueba tres casos a mano.
3. Si dice IA: sigue con R1.
4. Si dice híbrido: escribe qué parte hace cada una y dónde se juntan.

**Evidencia:** la sección 8 del PRD actualizada y, si es regla, los tres casos resueltos a mano.
**Aprendes:** una regla bien escrita se prueba en papel; un modelo, no.

### R1 · El prompt de sistema `[b]`
**Solo si tu producto usa IA.**
**Practicas:** escribir instrucciones que la IA obedezca.
1. Escribe en un archivo `prompts/<funcion>.md` el rol, la tarea, el formato de salida y qué hacer si falta información.
2. Prueba el mismo texto con tres entradas distintas.
3. Anota en qué falló y ajusta una línea a la vez.

**Evidencia:** el archivo del prompt, las tres salidas y qué cambiaste.

### R2 · El costo por token `[b]`
**Practicas:** saber cuánto cuesta lo que construyes.
1. Cuenta los tokens de entrada y de salida de una llamada (el mentor te dice dónde verlo).
2. Calcula el costo de una llamada y de mil llamadas.
3. Pon un límite de gasto en la consola de la API.

**Evidencia:** el cálculo y la captura del límite configurado.
**Aprendes:** una función "gratis" con 200 usuarios deja de ser gratis.

### R3 · Que la IA falle bien `[c]`
**Practicas:** manejar errores de un servicio externo.
1. Corta la llave a propósito (ponla mal en `.env`).
2. Observa qué ve el usuario.
3. Mejora el mensaje: "no pudimos generar el resumen, intenta de nuevo" en lugar de un error técnico.
4. Restaura la llave.

**Evidencia:** captura del mensaje antes y después.

### R4 · Sentry: cazar un error real `[b]`
**Practicas:** ver lo que el usuario ve.
1. Instala y configura Sentry en el proyecto.
2. Provoca un error a propósito en producción.
3. Encuéntralo en el panel: qué ruta, qué usuario, qué línea.
4. Corrígelo y confirma que ya no aparece.

**Evidencia:** captura del error en Sentry y del commit que lo corrigió.

### R5 · PostHog: un evento que diga algo `[b]`
**Practicas:** medir comportamiento, no vanidad.
1. Define el evento de tu métrica de éxito (por ejemplo `informe_generado`).
2. Instrumenta ese evento en el código.
3. Genera cinco eventos usándolo tú mismo.
4. Míralos en el panel y calcula el tiempo entre pasos.

**Evidencia:** captura del embudo con números reales (aunque seas tú).

### R6 · El rollback en vivo `[c]`
**Practicas:** deshacer sin pánico.
1. Publica un cambio que rompa algo (a propósito, pequeño).
2. Confírmalo en la URL.
3. Ejecuta el rollback desde Vercel.
4. Confirma que volvió y escribe en la bitácora cuánto tardaste.

**Evidencia:** tiempo del rollback y capturas de antes y después.

### R7 · Ensayar la demo del Demo Day `[c]`
**Practicas:** contar la historia en 6 minutos.
1. Llena `plantillas/guion-demo.md`.
2. Ensaya solo, cronometrado.
3. Ensaya con una persona del grupo y pídele que te diga qué parte no entendió.
4. Recorta hasta llegar a 6 minutos.

**Evidencia:** el guion lleno y el tiempo del último ensayo.
