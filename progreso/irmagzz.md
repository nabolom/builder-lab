# Bitácora · irmagzz

> Copia este archivo a `progreso/tu-nombre.md` y llena los datos de arriba.
> Después, cada bloque de práctica agrega una entrada nueva **arriba** de la anterior con `/cierre-semana`.
> El facilitador la lee antes de cada sesión. Sé honesto: la bitácora no se califica.

## Ficha

- **Nombre:** Irma González
- **Área:** innovación
- **Sistema:** macOS
- **Nivel con la terminal:** (c) la uso de vez en cuando
- **Sesión actual:** 2
- **Mi producto (nombre provisional):** Programación académica

---

## Ideas

<!-- Lo llena /idea. Tres fichas, una marcada como ELEGIDA. -->

### Idea 1: Programación académica · **ELEGIDA**

**Por qué la elijo:** es la que resuelve el dolor más grande. (Puntuación 19/20: dolor 5, alcance 4, dato 5, demostrabilidad 5.)

**Problema en una frase:** central (vicerrectoría académica) y los 31 campus pierden ~6 semanas y ~864 h porque la demanda de cada campus para los grupos-certificado llega por juntas, correos y llamadas, en formatos distintos y con distinta certeza, y nadie la ve consolidada hasta que central la arma a mano. Pasa cada ciclo académico.

**Quién:** el equipo de central que arma la oferta (persigue el dato campus por campus) y el responsable de oferta en cada campus (responde con estimaciones inciertas, sin ver qué pusieron los demás).

**Hoy lo resuelve con:** juntas, correos, chats y reuniones de Teams 1:1, y un Excel de propuesta de oferta (certificado, campus, alumnos) consolidado a mano.

**Costo hoy, por ciclo:** ~6 semanas. Central ~20 h/semana (~120 h); campus ~4 h/semana cada uno × 31 (~744 h). Si el número llega tarde o cambia, el grupo se cancela o se abre con un cupo que no se sostiene. Además, después de autorizar, algunos campus se quieren bajar y descompletan grupos.

**Si funciona, cambia:** ciclo de ~6 a ~3 semanas; central de ~20 a ~14 h/semana (~120 h → ~42 h por ciclo). Campus, efecto indirecto: ~744 h → ~372 h.

**Por qué importa ahora:** P5 (10-12 grupos) y P6 (20-25 grupos) están separados por una semana. Este ciclo marca el ritmo de todo el piloto.

**La versión mínima (4 sesiones):** una herramienta para hacer la siguiente programación académica. Entra: los campus capturan su demanda con nivel de certeza, y central arma los grupos viendo esa certeza. Queda fuera por ahora: la definición de horarios (siguiente versión).

**La función de IA (propuesta de Irma, a validar en /ia-o-regla):** un asistente que recoge el compromiso de cada campus en conversación, interpreta respuestas ambiguas ("unos 8, depende de si abre la carrera") y las normaliza marcando qué tan seguras son, le muestra a cada campus la demanda de los demás y le da a central una vista viva de qué combinaciones ya alcanzan el cupo mínimo y a qué campus hay que ir a buscar.

**El supuesto más riesgoso:** puede haber cambios hasta pocos días antes del arranque de clases. La herramienta no promete que todo salga bien: sirve para identificar los grupos y confirmarlos lo más posible. Supuesto a probar: que hacer visible la certeza de cada campus permite confirmar antes, aunque los cambios no desaparezcan. En palabras de Irma: sirve porque sabríamos qué nivel de seguimiento darle a cada campus para asegurar que la oferta se abra como debe.

**Datos:** el Excel real y los correos no entran al repo. El producto se construye con datos de prueba con las mismas columnas.

### Idea 2: Equipos multicampus

**Puntuación:** 12/20 (dolor 3, alcance 3, dato 2, demostrabilidad 4).

**Problema en una frase:** los equipos de alumnos de grupos multicampus arrancan sin acuerdos ni espacio común, y el docente no sabe quién contribuye hasta la entrega. Pasa en cada proyecto de cada grupo.

**Quién:** los equipos de alumnos de distintos campus y el docente que los acompaña y califica.

**Hoy lo resuelve con:** nada estructurado. Cada equipo se organiza como puede y el docente resuelve conflictos caso por caso.

**Costo hoy:** ~5 h de docente por grupo en conflictos y entregas que se rehacen. Se refleja en la parte baja de la satisfacción de los pilotos previos.

**Si funciona, cambia (estimación por verificar):** el docente pasa de ~3 h diarias preparando y evaluando a ~1 h diaria. Ojo: costo y meta están en unidades distintas (por grupo vs. diarias).

**La versión mínima (4 sesiones):** pendiente.

**La función de IA (propuesta):** ayudar al equipo a cerrar alcance, roles, entregables y horarios al arrancar, y avisar pronto al docente qué equipos no avanzan.

**El supuesto más riesgoso:** pendiente.

### Idea 3: Habilitación docente CLARA Multicampus

**Puntuación:** 15/20 (dolor 4, alcance 4, dato 3, demostrabilidad 4).

**Problema en una frase:** el Líder Académico Multicampus dedica ~40 h por docente por bimestre a habilitarlo en CLARA, uno a uno, y nadie sabe si el docente lo aplica bien hasta que alguien observa su clase. Pasa cada bimestre, con cada docente nuevo.

**Quién:** el Líder Académico Multicampus (una sola persona), el docente practitioner y su TA.

**Hoy lo resuelve con:** inducción en vivo, materiales por correo y acompañamiento caso por caso.

**Costo hoy:** ~40 h por docente por bimestre, concentradas en una persona. Con 20-25 grupos en P6, el acompañamiento 1 a 1 no alcanza.

**Si funciona, cambia:** de ~40 h a ~30 h por docente por bimestre (~200-250 h liberadas en P6).

**La versión mínima (4 sesiones):** pendiente.

**La función de IA (propuesta):** responder dudas del modelo CLARA mientras el docente prepara su clase, revisar su plan de sesión contra los cinco elementos del modelo y avisar al Líder Académico qué docentes necesitan acompañamiento humano.

**El supuesto más riesgoso:** pendiente.

## Hipótesis

<!-- Lo llena /problematiza. -->

### Hipótesis · Programación académica (2026-12-04)

**Resultado de /problematiza: SOBREVIVE.** El dolor está medido con un caso real (3 semanas de rearmado, 20 de 35 grupos afectados) y el riesgo principal (que los campus la usen) tiene umbral de éxito y criterio de muerte.

**Creemos que** el equipo de central que coordina la programación académica multicampus (hoy la líder del proyecto; pronto la persona responsable de operación académica multicampus) tiene un problema para **confirmar a tiempo cuántos alumnos aporta cada campus a cada grupo-certificado**
**cuando** arma la oferta de cada periodo (P5 y P6, separados por una semana),
**y hoy lo resuelve con** un Excel compartido con los campus, correos, sesiones 1 a 1 y apoyo de la dirección de operación académica,
**lo que le cuesta** ~3 semanas de rearmado, ~20 de 35 grupos afectados, sesiones de corrección con ~15 campus (30-60 min, hasta 2 por campus), y grupos que se cierran y se vuelven presenciales chicos que no dan el margen de eficiencia.

**Si le damos** una herramienta donde cada campus captura su proyección de alumnos por certificado con un nivel de certeza, y central arma los grupos viendo esa certeza,
**esperamos que** los campus capturen y actualicen ahí (no por correo) y que central sepa a qué campus darle seguimiento antes de que el grupo se caiga,
**y lo mediremos con:**
- 26 de 31 campus completan su captura antes de la fecha límite.
- 15 de 31 la llenan sin recordatorio de central.
- 85 % de los cambios se hacen en la herramienta, y 100 % de los cambios críticos.
- Campus con sesión 1 a 1 de corrección: de ~15 a 6-8.
- Ciclo de confirmación: de ~6 a ~3 semanas.

**El supuesto más riesgoso es** que los campus usarían la herramienta en vez de contestar por correo o no contestar.
**Lo consideraríamos falso si** menos del 40 % de los campus (12 o menos de 31) la usan, o si las reuniones y el seguimiento 1 a 1 aumentan frente al ciclo actual.

**Notas para el PRD:**
- Cupo por grupo: mínimo 4, máximo 12. Cambio crítico: el que obliga a bajar un campus porque el grupo sale de esos márgenes.
- Hay dos fallas distintas: el dato de origen no confirmado (rearmado) y las bajas de último momento (alumnos que no se inscriben). Irma quiere atacar las dos.
- La vara: el plan B sin producto es que los campus confirmen su propia proyección y agregar una columna de certeza al Excel. El producto tiene que hacer algo que ese Excel no pueda.
- La programación por campus no sirve porque asumía que un solo campus decide todo; en multicampus la decisión cambió de dueño.
- Usuario principal probable: la persona nueva de operación académica multicampus, que heredará el proceso.

## PRD

<!-- Enlace al archivo en docs/prd/ y la fecha de la última versión. -->

[`prds/irmagzz.md`](../prds/irmagzz.md) · versión 1.0 · 2026-12-11 · rama `prd/irmagzz`.

- **Alcance (3):** abrir periodo y capturar demanda (alumnos, certeza, turno) · proponer grupos con parámetros ajustables · confirmar grupos con los campus (incluye recordatorios automáticos, en riesgo de tiempo).
- **Fuera:** horario y aulas multicampus (siguiente fase, antes de marzo 2027), inscripción, sistema escolar, carga directa de dirección nacional.
- **Métrica principal:** 26 de 31 campus capturan antes de la fecha límite; 15 de 31 sin recordatorio humano.
- **IA, regla o híbrido:** por decidir en /ia-o-regla.

---

## Entradas

### 2026-12-11 · Cierre del bloque (sesión 1 completa)

**Hice:** mi PRD y lo subí a main (PR #19, merge hecho por mí).
**Aprendí:** sé que quiero hacer algo complejo, pero no se puede todo al mismo tiempo: lo partí en niveles (3 funciones ahora; horario, aulas y recomendación en la siguiente fase, antes de marzo 2027).
**Me costó:** definir los distintos niveles del proyecto. Se destrabó al separar alcance y siguiente fase.
**Duda para el facilitador:** ninguna nueva (sigue abierta la estimación de tiempo por historia para el Demo Day).
**Commits:** 9c69e83, 79488a8, a0aff3e (merge 4cd4f75).
**Siguiente paso:** /ia-o-regla (sesión 2).
**Retos completados:** ninguno.

### 2026-12-11 · Sesión 1 → 2 · /arranque y /prd

**Hice:** /arranque (12 de 12 en verde). Busqué un PRD que creía hecho: no estaba en el repo ni en la laptop. Lo rehice con /prd: 10 secciones, 5 historias de usuario, rama `prd/irmagzz`.
**Aprendí:** el alcance tiene máximo 3 funciones; reorganizarlas por el ciclo del periodo (capturar → proponer → confirmar) me dejó meter todo sin pasarme. Horarios partido en dos: turno compatible ahora (regla), recomendación de horario y aulas después. Ordenar historias por riesgo, no por facilidad.
**Me costó:** decidir el primer usuario (quedó la Líder de Operación Multicampus; los directores de campus son el usuario clave del supuesto). Dejar cosas fuera.
**Duda para el facilitador:** ¿cuánto tiempo extra fuera de sesiones requiere llegar al Demo Day con las 5 historias? Estimarlo por historia.
**Commits:** rama `prd/irmagzz`, PR #19. /revisa-pr: PASA (6 de 6; permisos n/a). Expliqué por qué HU-1 va antes que HU-4: ordenar por riesgo de adopción, no por complejidad.
**Siguiente paso:** merge del PR #19 y luego /ia-o-regla (sesión 2).
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /problematiza

**Hice:** /problematiza sobre Programación académica: 13 preguntas, hipótesis escrita. La idea SOBREVIVE.
**Aprendí:** son dos fallas distintas (dato de origen sin confirmar y bajas de último momento); el silencio de un campus ya es señal de riesgo; mi plan B sin producto (proyección del campus + columna de certeza en el Excel) es la vara que el producto tiene que superar.
**Me costó:** ponerle número a "qué tendría que ver para creer" (pedí ideas).
**Duda para el facilitador:** —
**Commits:** rama bitacora/irmagzz-problematiza.
**Siguiente paso:** /prd.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /idea y primer PR

**Hice:** /arranque (12 de 12 en verde). /idea: tres ideas con ficha y puntuación; elegí Programación académica (19/20). Subí mi rama y abrí mi primer PR (#5). /revisa-pr: PASA.
**Aprendí:** separar el problema de la solución; poner meta "de X a Y" a cada idea; que mi herramienta no elimina la incertidumbre, la hace visible. Diferencia entre push (subir a mi rama) y PR (pedir revisión antes de juntar con main).
**Me costó:** se me cruzaron las metas de las ideas 2 y 3; las separamos.
**Duda para el facilitador:** —
**Commits:** rama bitacora/irmagzz, PR #5. Bloqueo de permisos de ayer resuelto (ya tengo escritura).
**Siguiente paso:** /problematiza sobre Programación académica.
**Retos completados:** —

### 2026-12-03 · Pre-work · Arranque

**Hice:** /arranque. Script de verificación con 12 de 12 revisiones en verde. Creé la bitácora.
**Aprendí:** —
**Me costó:** —
**Duda para el facilitador:** necesito acceso de escritura a nabolom/builder-lab (push dio 403) para abrir mi primer PR.
**Commits:** bitácora en rama bitacora/irmagzz, sin subir (bloqueo: 403).
**Siguiente paso:** llenar la ficha y correr /idea para elegir un problema real antes de la sesión 1 (vie 4 dic).
**Retos completados:** —

RESULTADO: TODO LISTO
```
git 2.56.1 · node v26.14.0 · npm 11.21.3 · gh 2.106.0 (sesión: irmagzz)
Claude Code 2.1.336 · VS Code ok · firma git ok · remote builder-lab ok · .env bloqueado
```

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

