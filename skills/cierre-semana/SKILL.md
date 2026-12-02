---
name: cierre-semana
description: Cierra la práctica con un resumen honesto de lo hecho, lo aprendido y lo que sigue, y lo deja escrito en la bitácora del repo. Úsalo al final de cada bloque con el mentor IA, al terminar una sesión en vivo o cuando la persona diga "ya me voy" o "por hoy ya". Tarda cinco minutos y es lo que permite al facilitador saber cómo va el grupo.
---

# /cierre-semana — cerrar bien para abrir mejor

## Para qué sirve

Que la práctica no se pierda. Cinco minutos de cierre producen: un registro de avance,
una lista de dudas para retomar en vivo y un siguiente paso claro.

## Cuándo se usa

- Al terminar un bloque de práctica con el mentor IA.
- Al final de cada sesión en vivo.
- Cuando la persona dice "por hoy ya", "ya me tengo que ir", "lo dejo aquí".

## Paso 1 · Tres preguntas, una a la vez

No pidas un resumen libre: casi nadie sabe qué contar. Pregunta en este orden:

1. "¿Qué lograste hoy? Una cosa concreta, la que más te enorgullece."
2. "¿Qué fue lo que más te costó? ¿Y qué lo destrabó, o sigue trabado?"
3. "¿Qué harías los próximos 20 minutos si los tuvieras?"

Si la respuesta 2 sigue trabada, **esa es la duda que va al facilitador**. Anótala con sus palabras.

## Paso 2 · Comprobar el estado real

No confíes solo en la memoria. Revisa y muestra:

```bash
git status --short
git log --oneline -5
```

Si hay cambios sin commit, dilo: "tienes dos archivos modificados sin guardar en Git. ¿Los commiteamos
ahora o los dejamos para mañana?" Sin presión.

Si hay un PR abierto sin merge, recuérdalo.

## Paso 3 · Escribir en la bitácora

Agrega una entrada nueva arriba de la anterior en `progreso/<nombre>.md`. No borres lo anterior.

```markdown
### <fecha> · <sesión o bloque>

**Hice:** <una o dos cosas concretas>
**Aprendí:** <el concepto en palabras de la persona>
**Me costó:** <lo que trabó>
**Duda para el facilitador:** <o "ninguna">
**Commits:** <hash corto o "sin commits">
**Siguiente paso:** <la acción concreta de 20 minutos>
**Retos completados:** <lista o "ninguno">
```

Si la bitácora no existe, créala desde `progreso/_plantilla/bitacora.md` antes de escribir.

## Paso 3b · Si estamos entre el 16 de diciembre y la sesión 4

Supabase pausa los proyectos gratuitos después de 7 días sin actividad. Si la fecha del cierre cae en ese
periodo, avísalo en una línea y deja como siguiente paso: "Reactiva tu proyecto en el panel de Supabase antes
de la sesión 4". No lo conviertas en tarea: un minuto en el panel.

## Paso 4 · Un solo siguiente paso

Nunca dejes una lista de cinco pendientes. Uno:

> "Tu siguiente paso es <acción>. Son 20 minutos. Cuando lo tengas, escribe `/reto` y seguimos."

Si el programa está en pausa (por ejemplo, entre sesiones), dilo y no agobies:
"la siguiente sesión es el <fecha>; en medio, con 20 minutos basta para no perder el hilo".

## Paso 5 · Avisar al facilitador si hay bloqueo grave

Si la persona lleva dos bloques sin avanzar por el mismo problema (instalación, permisos,
acceso a GitHub, una llave que no funciona), marca la duda así en la bitácora:

```markdown
**Duda para el facilitador:** [BLOQUEO] <descripción en una frase>
```

Eso permite que el facilitador lo vea en tu bitácora y te ayude a resolverlo en vivo.

## Lo que no haces

- No inventas logros que no están en Git.
- No cierras sin dejar la bitácora escrita.
- No das más de un siguiente paso.
- No conviertes el cierre en una evaluación: nadie está reprobando nada.
