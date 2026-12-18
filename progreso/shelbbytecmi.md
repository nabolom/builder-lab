# Bitácora · Shelbby Chapa

> Copia este archivo a `progreso/tu-nombre.md` y llena los datos de arriba.
> Después, cada bloque de práctica agrega una entrada nueva **arriba** de la anterior con `/cierre-semana`.
> El facilitador la lee antes de cada sesión. Sé honesto: la bitácora no se califica.

## Ficha

- **Nombre:** Shelbby Chapa
- **Área:** Growth y Atracción B2C
- **Sistema:** Windows 11
- **Nivel con la terminal:** (b) la he abierto alguna vez
- **Sesión actual:** 1
- **Mi producto (nombre provisional):** Tablero de seguimiento de iniciativas
---

## Ideas

<!-- Lo llena /idea. Tres fichas, una marcada como ELEGIDA. -->

### Idea: Iniciativas en un solo lugar · **ELEGIDA**

> Por qué: es más fácil de demostrar y no necesita aprobaciones ni conexiones de otras áreas. Puntaje 20/20.

**Problema en una frase:** La líder de iniciativas estratégicas pierde ≈10 h a la semana actualizando PDFs a mano y 3 sesiones semanales de alineación, porque el avance de 14 iniciativas vive en archivos con muchas versiones y sin trazabilidad.

**Quién:** Líder de iniciativas estratégicas y líderes de canal (Atracción B2C), después de cada reunión donde se toman decisiones.

**Hoy lo resuelve con:** PDFs actualizados a mano + presentación con brief de cards e hipótesis por iniciativa.

**Si funciona, cambia:** de 10 h a 2 h/semana actualizando · de 3 sesiones a 1 por semana.

**La versión mínima (4 sesiones):** lista de iniciativas con 6 campos (nombre, responsable, canal a impactar, estatus, hipótesis, última decisión). El backlog (≈60) entra como un valor de estatus. Datos de prueba, no los PDFs reales. Candidato por decidir en el PRD: actividades dentro de cada iniciativa.

**La función de IA (tentativa, híbrido):** la IA lee una nota de reunión o un mensaje y propone a qué iniciativa aplica y la decisión en una línea; una regla valida que la iniciativa exista y el estatus sea válido; la líder confirma antes de guardar. Confirmar con `/ia-o-regla`.

**El supuesto más riesgoso:** que nadie lo actualice después de las reuniones.

### Idea: Cruce semanal Salesforce + Excel

> Puntaje 12/20 (dolor 5 · alcance 1 · dato 5 · demo 1).

**Problema en una frase:** La líder de iniciativas estratégicas y su equipo pierden ≈5 h a la semana cruzando a mano datos descargados de Salesforce con un Excel, cada semana, para el reporte semanal.

**Quién:** Líder de iniciativas estratégicas + quien descarga los datos de Salesforce (Atracción B2C y Hub de Conversión), un día a la semana.

**Hoy lo resuelve con:** descarga de Salesforce → Excel → cruce con ayuda de Claude.

**Si funciona, cambia:** de 5 h a 30 min por semana.

**La versión mínima (4 sesiones):** pendiente. Idea: subir los dos archivos ya descargados en lugar de conectarse a Salesforce (sube el alcance).

**La función de IA:** pendiente.

**El supuesto más riesgoso:** pendiente.

### Para después (no pasaron el filtro de "¿quién lo sufre?")

- Crear landing pages, lead magnets y diagnósticos sin saber cómo construirlas ni diseñarlas (lo sufre otra persona, puesto sin identificar).
- Aprobaciones de landings con Transformación Digital y Marketing (ídem).
## Hipótesis

<!-- Lo llena /problematiza. -->

**Creemos que** la líder de iniciativas estratégicas y 5 líderes de canal (Atracción B2C) tienen un problema de información dispersa y desactualizada sobre el avance de las iniciativas
**cuando** sale una decisión de una reunión (≈9 veces al mes) y en las juntas de seguimiento (3 por semana)
**y hoy lo resuelve con** transcripción → Claude → PDF, y luego copiar la decisión a SharePoint, mensajes, correos y aviso a su líder (el Planner se abandonó),
**lo que le cuesta** ≈1 h por ciclo (≈2 h/semana) + ≈15 min por junta re-explicando lo ya decidido × 6 personas (≈4.5 h de equipo/semana), e iniciativas que no avanzan por falta de tiempo en las juntas.

**Si le damos** un solo lugar con las iniciativas (6 campos) donde la decisión de cada reunión se registra a partir de la transcripción y que reemplaza al PDF y al Planner,
**esperamos que** los líderes lleguen a las juntas sabiendo lo ya decidido
**y lo mediremos con** preguntas sobre cosas ya decididas por junta (línea base: contar desde la semana del 2026-12-07); meta: 0 en 4 semanas de uso.

**El supuesto más riesgoso es** que la usarían y la mantendrían al día (antecedente: el Planner se abandonó por tedioso y porque la verdad vivía en el PDF).
**Lo consideraríamos falso si**, después de 4 semanas de uso, en más de la mitad de las juntas se sigue preguntando algo ya decidido, o la herramienta pasa más de 1 semana sin actualizarse después de una reunión.

**Veredicto:** SOBREVIVE, con ajuste. La métrica "de 10 h a 2 h" se descarta: el caso real da ≈2 h/semana de copiado. La métrica principal pasa a ser las preguntas repetidas en juntas.

**Requisitos que salieron de aquí (para el PRD):**
- Actualizar debe costar menos que hoy (≤20 min por reunión), o pasa lo del Planner.
- Una sola fuente de verdad: si el PDF sigue existiendo "por si acaso", el producto sobra.
- Pregunta abierta: ¿los avisos a involucrados y a la líder los manda el producto o siguen a mano?

## PRD

<!-- Enlace al archivo en docs/prd/ y la fecha de la última versión. -->

- `prds/shelbbytecmi.md` · v1.0 · 2026-12-03 · PR #2: https://github.com/nabolom/builder-lab/pull/2 (fusionado a `main` el 2026-12-04).
- Alcance: lista + vista consolidada · registrar decisión (se suma al historial) · detalle con historial.
- Fuera: actividades estilo Planner, avisos automáticos, exportar a PDF, permisos de edición por líder.
- Métrica principal: preguntas sobre cosas ya decididas por junta → 0 en 4 semanas de uso.

---

## Entradas

<!-- La más reciente arriba. Formato:

### 2026-12-04 · Sesión 1

**Hice:** ...
**Aprendí:** ...
**Me costó:** ...
**Duda para el facilitador:** ...
**Commits:** ...
**Siguiente paso:** ...
**Retos completados:** ...

-->

### 2026-12-04 · Arranque (sesión 1)

**Hice:** /arranque. RESULTADO: TODO LISTO. Mismas versiones que ayer (git 2.55.0 · node v26.14.0 · npm 11.21.3 · gh 2.106.0 con sesión · VS Code 1.149.0 · Claude Code 2.1.336 · firma de Git · remote builder-lab). El script `arranque.ps1` no corrió porque los permisos bloquearon `-ExecutionPolicy Bypass`; hice las revisiones una por una.
**Siguiente paso:** subir la rama `bitacora/shelbbytecmi-1204` y abrir el PR de la bitácora.

### 2026-12-04 · PR #2 fusionado

**Hice:** el PR #2 (PRD) se fusionó a `main`. Actualicé mi copia local con `git checkout main` y `git pull` (fast-forward, 4 archivos). Rama nueva `bitacora/shelbbytecmi-1204` para esta entrada.
**Aprendí:** "fast-forward" significa que Git solo adelanta mi copia, sin mezclar ni conflictos. Hasta la bitácora entra a `main` por pull request.
**Pendiente:** línea base desde el lunes 7 de diciembre (contar en cada junta las preguntas sobre cosas ya decididas). Pregunta abierta: ¿los avisos los manda el producto o siguen a mano?
**Siguiente paso:** subir esta rama y abrir un PR pequeño de la bitácora.

### 2026-12-03 · /revisa-pr del PR #2

**Hice:** /revisa-pr del PR #2. Veredicto: PASA (secretos ✅, datos personales ✅, permisos n/a, alcance ✅, funciona ✅, se entiende ✅).
**Aprendí:** "si existe el PDF, vuelve a ser la fuente de verdad". Decidí dejar mi nombre visible en el repositorio público.
**Siguiente paso:** pedir revisión del PR #2 al facilitador o a mi pareja; tras el merge, `git checkout main && git pull`.

### 2026-12-03 · Subir el PRD

**Hice:** el facilitador me dio acceso de escritura; commit de la bitácora (`2c3224e`), push de la rama y PR #2.
**Aprendí:** el 403 era de permisos, no de mi comando; con acceso, el mismo `git push` funcionó. `-u` conecta la rama local con la de GitHub.
**Duda para el facilitador:** ninguna (bloqueo del push resuelto).
**Commits:** `718ce6a`, `2c3224e` · PR: https://github.com/nabolom/builder-lab/pull/2
**Siguiente paso:** `/revisa-pr` sobre el PR #2 y pedir revisión.

### 2026-12-03 · Cierre de práctica (antes de la sesión 1)

**Hice:** terminar el PRD de mi producto (`/idea` → `/problematiza` → `/prd`), y mi primer commit en una rama.
**Aprendí:** mi "tablero" era una solución; el problema real son las juntas que se van en re-explicar lo ya decidido. Rama, add, commit y que un `warning:` no es un error.
**Me costó:** el push a GitHub, sigue trabado por los permisos.
**Duda para el facilitador:** `git push` da 403: mi usuario `shelbbytecmi` tiene permiso de solo lectura en `nabolom/builder-lab`. Ya pedí acceso de escritura.
**Commits:** `718ce6a` (rama `prd/shelbbytecmi`, sin subir). La bitácora tiene cambios sin commit.
**Siguiente paso:** con el acceso aceptado, commit de la bitácora, subir el PRD y abrir el pull request (20 min).
**Retos completados:** ninguno del banco todavía (add, commit y rama practicados con el PRD).

### 2026-12-03 · /prd

**Hice:** /prd. PRD v1.0 en `prds/shelbbytecmi.md` (3 funciones, 4 fuera de alcance, 5 historias). Agregué a los líderes de los líderes como usuarios de consulta. Primer commit `718ce6a` en la rama `prd/shelbbytecmi`.
**Aprendí:** rama, add, commit; un `warning:` no es un error. "Actividades" estilo Planner era repetir lo que fracasó; lo que quiero es un historial de lo hecho.
**Bloqueo:** `git push` denegado (403): mi usuario tiene permiso de solo lectura en `nabolom/builder-lab`. Pedí al facilitador acceso de escritura.
**Siguiente paso:** cuando tenga acceso, `git push -u origin prd/shelbbytecmi` y `gh pr create`.

### 2026-12-03 · /problematiza

**Hice:** /problematiza con el caso real de hoy. Hipótesis escrita, supuesto riesgoso y criterio de muerte. Veredicto: sobrevive con ajuste.
**Aprendí:** mi estimación (10 h/semana) era 5 veces mayor que el caso real (≈2 h/semana); el costo grande está en las juntas re-explicando (≈4.5 h de equipo/semana). El Planner ya se abandonó: es el antecedente de mi supuesto más riesgoso.
**Tarea:** desde la semana del 7 de diciembre, en cada junta de seguimiento anotar cuántas veces se pregunta algo ya decidido (línea base).
**Siguiente paso:** `/prd`.

### 2026-12-03 · /idea

**Hice:** /idea. 5 problemas en bruto con 3 lentes → filtro → 2 sobrevivientes. Uní "avance en PDFs" y "otras áreas sin alineación" porque tienen el mismo cambio esperado. Elegí "Iniciativas en un solo lugar" (20/20).
**Aprendí:** mi "tablero de seguimiento" era una solución; el dolor es 10 h/semana de PDFs y 3 sesiones de alineación. "El área" no es un usuario: hace falta un puesto.
**Duda abierta:** ¿las actividades dentro de cada iniciativa entran en la versión mínima? Decidir en el PRD.
**Siguiente paso:** `/problematiza` para intentar tumbar la idea, empezando por el supuesto "nadie lo actualiza después de las reuniones".

### 2026-12-03 · Arranque

**Hice:** /arranque. Revisión de instalación: RESULTADO: TODO LISTO.
git 2.55.0 · node v26.14.0 · npm 11.21.3 · gh 2.106.0 (sesión iniciada) · VS Code 1.149.0 · Claude Code 2.1.336 · firma de Git configurada · remote builder-lab.
**Siguiente paso:** llenar nombre y área en la ficha; después `/idea` para elegir problema.
