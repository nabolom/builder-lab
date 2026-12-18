# Bitácora · <tu nombre>

> Copia este archivo a `progreso/tu-nombre.md` y llena los datos de arriba.
> Después, cada bloque de práctica agrega una entrada nueva **arriba** de la anterior con `/cierre-semana`.
> El facilitador la lee antes de cada sesión. Sé honesto: la bitácora no se califica.

## Ficha

- **Nombre:** Alex Zavala
- **Área:** growth
- **Sistema:** macOS
- **Nivel con la terminal:** (b) la he abierto alguna vez
- **Sesión actual:** 1
- **Mi producto (nombre provisional):** Filtro de atribución de leads

---

## Problemas

<!-- Lo llenas en la sesión 1, ejercicio 1. Tres problemas del pre-work y los cinco criterios.
     Escribe sí o no en cada celda y marca con una X el que eliges. -->

| Criterio | Problema 1 | Problema 2 | Problema 3 |
|---|---|---|---|
| Tiene dueño (puesto o área) | | | |
| Ocurre seguido | | | |
| Cuesta (horas, errores o dinero) | | | |
| Se puede medir | | | |
| Cabe en el programa | | | |

**Elijo:** <problema>

**Por qué, en una línea:** <razón>

## Mapa del problema

<!-- Lo llenas en la sesión 1, ejercicio 2. Las columnas son las de plantillas/mapa-del-problema.md.
     Si un paso del "hoy" no existe, no se inventa. -->

| # | Paso | Quién lo hace | Con qué herramienta | Cuánto tarda | Dónde se pierde información | Dónde se repite el trabajo |
|---|---|---|---|---|---|---|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |

**Cuánto cuesta:** <minutos por caso> × <casos por semana> = <horas por semana>

**Supuesto más riesgoso:** <supuesto>

**Criterio de muerte:** <qué tendría que pasar para descartarlo>

## Ideas

<!-- Lo llena /idea. Tres fichas, una marcada como ELEGIDA. -->

## Hipótesis

**Creemos que** el equipo de growth (y tú como Líder de Growth) tiene un problema de atribución de leads inconsistente entre los 6 canales (marketing digital, prospección digital, socios comerciales, referidos, continuidad y Mi Propósito App — canal nuevo, pendiente por confirmar)
**cuando** los leads entran por distintos canales y el origen en Salesforce no distingue el canal en varios flujos — frecuencia real: pendiente por confirmar,
**y hoy lo resuelve con** mecanismos distintos por canal; el deck no documenta uno común. (Aparte, el periodo de conteo también difiere — Power BI por año natural, el equipo por ciclo — pero eso es un problema de reportes, no de atribución, y queda fuera de esta hipótesis.)
**lo que le cuesta** [Supuesto: horas de reconciliación manual y decisiones de inversión de pauta mal informadas] — costo real en horas o dinero: pendiente por confirmar.

**Si le damos** un filtro que cruce IDs y valide/asigne la atribución de cada lead antes de mandarlo al CRM,
**esperamos que** baje el % de leads con origen vacío o contradictorio,
**y lo mediremos con** [Supuesto: % de leads con origen vacío o contradictorio; línea base pendiente por confirmar].

**El supuesto más riesgoso es** que el problema realmente duele lo suficiente para justificar el producto — hoy solo hay un deck ejecutivo y una instrucción verbal de tu líder, no un caso comprobado ni una cifra real.
**Lo consideraríamos falso si**, en una muestra de registros del último mes que incluya al menos 3 canales, el % con origen vacío o contradictorio queda debajo de un umbral que fije tu líder (5% provisional, por confirmar); o si el error se concentra en un solo canal y se resuelve con una regla de etiquetado, sin necesidad de un filtro.

**Riesgo adicional:** el producto podría duplicar la iniciativa interna "Cuidado de canales y origen". Falta definir qué aporta este filtro que esa iniciativa no cubra — hoy esa iniciativa no mide ni tiene línea base, y este filtro sí lo haría.

**La idea:** se reduce. Antes del filtro completo, el primer paso real es una auditoría de datos (cuando haya acceso a Salesforce/Power BI) para confirmar el supuesto riesgoso.

## PRD

Enlace: `prds/alexavala.md` · Versión 1.0 · 2026-12-11. PR: https://github.com/nabolom/builder-lab/pull/12

---

## Entradas

### 2026-12-11 · Nota para el inicio de la siguiente sesión

**Hice:** nada nuevo — es una nota de cierre antes de salir.
**Aprendí:** —
**Me costó:** —
**Duda para el facilitador:** ninguna.
**Commits:** 1b9bd4b (último commit de mi rama, ya mezclado a `main`).
**Siguiente paso:** el PR #12 ya fue aprobado y mezclado a `main`. Al retomar: escribir `/arranque`, hacer `git pull` en `main`, y seguir con el correo pidiendo acceso a Salesforce/Power BI y confirmación del canal nuevo con mi líder.
**Retos completados:** ninguno.

### 2026-12-11 · Cierre de práctica

**Hice:** completé la hipótesis, el PRD y el PR del "Filtro de atribución de leads" (PR #12, abierto, sin merge todavía).
**Aprendí:** saber qué se va a medir, con base en el deck, aunque la cifra real siga pendiente.
**Me costó:** entender la secuencia de Git (rama, commit, push, PR) — costó, pero quedó resuelto corriendo los comandos juntos.
**Duda para el facilitador:** ninguna.
**Commits:** bee10d7, 2ee26e6.
**Siguiente paso:** escribir y mandar un correo pidiendo datos más concretos (acceso a Salesforce/Power BI o cifras reales) para la auditoría.
**Retos completados:** ninguno.

### 2026-12-11 · Sesión 1 (durante el tiempo de puesta al día de la sesión 2)

**Hice:** arranque del repo, `/problematiza` e `/prd` para "Filtro de atribución de leads".
**Aprendí:** el problema todavía no tiene evidencia propia (solo deck ejecutivo + instrucción verbal del líder); el periodo de conteo (año natural vs. ciclo) es un problema distinto al de atribución, y no hay que mezclarlos.
**Me costó:** no saltarme `/problematiza` cuando sentía que ya tenía el problema claro — faltaba el supuesto riesgoso y el criterio de muerte.
**Duda para el facilitador:** Acceso a Salesforce y Power BI para la auditoría; confirmar con mi líder que el canal nuevo es Mi Propósito App y el umbral del criterio de muerte.
**Commits:** pendiente (PRD aún no subido).
**Siguiente paso:** conseguir acceso a Salesforce/Power BI y auditar una muestra real de al menos 3 canales del último mes.
**Retos completados:** ninguno todavía — fui directo a `/problematiza` y `/prd` por presión de tiempo de la sesión 2.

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
