# Bitácora · ChrisCardenas1

> Copia este archivo a `progreso/tu-nombre.md` y llena los datos de arriba.
> Después, cada bloque de práctica agrega una entrada nueva **arriba** de la anterior con `/cierre-semana`.
> El facilitador la lee antes de cada sesión. Sé honesto: la bitácora no se califica.

## Ficha

- **Nombre:** Christopher Cárdenas
- **Área:** innovación
- **Sistema:** macOS
- **Nivel con la terminal:** (a) nunca la he abierto
- **Sesión actual:** 1
- **Mi producto (nombre provisional):** Turno de palabra Multicampus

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

Puntaje (/idea, 2026-12-04), de 1 a 5: Dolor · Alcance · Dato · Demostrabilidad

| | Dolor | Alcance | Dato | Demo | Total |
|---|---|---|---|---|---|
| A · Reportes de encuestas | 5 | 4 | 4 | 5 | 18 |
| B · Repositorio de hallazgos | 3 | 4 | 4 | 3 | 14 |
| C · Interacción Multicampus | 5 | 3 | 3 | 5 | 16 |

### Idea C: Turno de palabra en Multicampus · **ELEGIDA**

**Por qué la elijo:** es un proyecto estratégico para la universidad y está afectando fuertemente la experiencia de los alumnos (NPS de -60; no es la única causa, pero contribuye).

**Problema en una frase:** los alumnos de Multicampus pierden la oportunidad de participar con el docente en línea porque tienen que pedirle al Teaching Assistant que levante la mano por ellos en Teams, en cada clase.

**Quién:** alumnos en los salones Multicampus, durante la clase en vivo. También lo viven el Teaching Assistant (hace de puente) y el docente en línea (no ve quién pidió la palabra ni en qué orden).

**Hoy lo resuelve con:** el alumno le avisa al Teaching Assistant y este levanta la mano manualmente en Teams.

**Evidencia:** aparece en las encuestas y en los comentarios de los Teaching Assistants.

**Si funciona, cambia:** el alumno pide la palabra sin intermediario y el docente ve el orden de las intervenciones. Pendiente de medir el número de hoy (participaciones por clase, minutos de espera o NPS de la parte de interacción).

**La versión mínima (4 sesiones):** pendiente para `/problematiza` y `/prd`. No se conecta con Teams; sería una app aparte con datos de prueba.

**La función de IA:** pendiente para `/ia-o-regla`. Ordenar turnos parece una regla, no IA.

**El supuesto más riesgoso:** pendiente para `/problematiza`.

### Idea A: Reportes de encuestas y entrevistas

**Problema en una frase:** el analista de innovación pierde hasta 2 días de trabajo intensivo en cada reporte porque revisa las respuestas a mano y diseña el reporte desde cero, unas 3 veces por piloto.

**Quién:** analista de innovación, al cerrar encuestas de medio término, encuestas de cierre y entrevistas semiestructuradas de cierre.

**Hoy lo resuelve con:** descarga a Excel (Google Forms, Microsoft Forms, notas de entrevistas), revisión manual, conclusiones y diseño del reporte. El diseño es lo que más tiempo toma.

**Si funciona, cambia:** de 2 días por reporte a tener el reporte al día siguiente de cerrar los datos.

**Pendiente:** cuántos pilotos corren al mes.

### Idea B: Repositorio de hallazgos

**Problema en una frase:** el analista de innovación alimenta a mano el repositorio de hallazgos de pilotos y proyectos, así que los hallazgos tardan en llegar a quienes los consultan.

**Quién:** lo alimenta el analista de innovación. Lo consultan él, los equipos de desarrollo y diseño de producto y los líderes de proyecto.

**Hoy lo resuelve con:** un Excel alimentado a mano. Quien lo consulta sí encuentra lo que busca.

**Si funciona, cambia:** los días entre que termina un reporte y que sus hallazgos llegan al repositorio, de X (pendiente de medir) al mismo día.

**Nota:** está ligada a A, porque los hallazgos nacen en el reporte.

## Hipótesis

<!-- Lo llena /problematiza. -->

### Hipótesis (2026-12-04)

**Creemos que** los alumnos de las clases Multicampus tienen un problema para pedir la palabra al docente en línea
**cuando** el docente hace una pregunta en clase y hasta 4 campus quieren participar a la vez (se repite desde el piloto 1; vamos en el piloto 4),
**y hoy lo resuelven con** avisarle al Teaching Assistant, que se levanta a levantar la mano en Teams, o con una paleta gigante de "mano levantada",
**lo que les cuesta** participaciones que se pierden o llegan tarde, dudas que se quedan sin resolver o se resuelven con una IA en el celular, y contribuye a un NPS de -60.

**Si le damos** una forma de pedir la palabra desde su celular, sin aparecer como un cuadro más en Teams, y al docente una vista con quién pidió la palabra y en qué orden,
**esperamos que** el alumno pida la palabra sin pasar por el TA y el docente la conceda por su cuenta, en orden
**y lo mediremos con** una clase muestra en la que al menos 5 alumnos pidan la palabra desde el celular y el docente se la conceda en el orden solicitado, sin el TA.

**El supuesto más riesgoso es** que lo usarían: (c1) los alumnos sacarían el celular en lugar de la paleta o el TA, y (c2) el docente miraría una pantalla extra mientras da clase.
**Lo consideraríamos falso si** en 2 clases muestra menos de 3 alumnos lo usan, o el docente da la palabra desde la pantalla en menos de 5 de cada 10 solicitudes.

**Resultado: la idea SE REDUCE.** Pasa de "mejorar la interacción y el NPS de Multicampus" a "pedir y dar la palabra en orden sin el TA". El remodelado ya ataca audio, red e imagen; la paleta funciona a medias (no deja claro quién ni en qué orden).

**Regla de diseño:** el alumno no debe aparecer como un cuadro más en la videollamada de Teams.

**Abierto:**
- Entrevistar a docentes (todavía no hay datos de ellos; c2 es el supuesto más frágil).
- Medir cuántas participaciones se pierden por clase hoy.
- Qué parte del NPS de -60 viene de la interacción.
- Fuera de alcance por ahora: interacción entre alumnos de distintos campus.

## PRD

<!-- Enlace al archivo en docs/prd/ y la fecha de la última versión. -->

`prds/ChrisCardenas1.md` · versión 1.0 · 2026-12-04. Alcance: pedir la palabra (con texto opcional), ver la fila en orden, dar la palabra. Decisión: regla. Métrica: clase muestra en el piloto 5 (febrero 2027). PR: https://github.com/nabolom/builder-lab/pull/6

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

### 2026-12-11 · Arranque

**Hice:** corrí `/arranque`. 12 de 12 revisiones en verde (Claude Code 2.1.345). RESULTADO: TODO LISTO. Mi laptop iba 24 cambios atrás de GitHub y tenía una segunda bitácora en minúsculas (`chriscardenas1.md`) que nunca se subió; la quité, traje los cambios con `git pull` y pasé nombre y área a esta bitácora.
**Aprendí:** la carpeta de mi laptop no se actualiza sola: hay que traer los cambios de GitHub con `git pull`. En Mac, `ChrisCardenas1.md` y `chriscardenas1.md` son el mismo archivo para el sistema, así que chocan.
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** pendiente (nombre, área y esta entrada).
**Siguiente paso:** guardar este cambio con commit y pull request.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /revisa-pr

**Hice:** revisé el PR #6 con las seis puertas. Veredicto: PASA (sin secretos ni datos personales; permisos no aplica).
**Aprendí:** antes de cada merge se revisa qué resuelve el cambio y que no lleve llaves ni datos de personas. "Fuera de alcance" es la puerta que frena el "¿y si además...?".
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** —
**Siguiente paso:** que alguien del equipo revise el PR #6; después, merge.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /prd

**Hice:** PRD de una página en `prds/ChrisCardenas1.md`, con 3 funciones, 3 cosas fuera de alcance, métrica, riesgos y 3 historias de usuario ordenadas por riesgo (docente primero).
**Aprendí:** lo que queda fuera protege el producto; quise agregar interacción entre campus y preguntas escritas, y metí solo lo escrito dentro de "pedir la palabra". La tarea es una regla, no IA.
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** 96056f7 · PR #6
**Siguiente paso:** rama, commit y primer pull request del PRD.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /problematiza

**Hice:** 13 preguntas sobre la idea C. Salió una hipótesis con supuesto riesgoso y criterio de muerte. La idea se reduce a "pedir y dar la palabra en orden sin el TA".
**Aprendí:** el remodelado y la paleta ya resuelven parte del problema; mi producto tiene que aportar lo que no cubren (quién y en qué orden). Conectarse a Teams desde el celular no sirve porque llena la pantalla de cuadros.
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** —
**Siguiente paso:** entrevistar a docentes; `/prd` con la idea C reducida.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · /idea

**Hice:** 8 ideas en bruto con tres lentes, agrupadas en 3 problemas (A, B, C). Los tres pasaron el filtro. Elegí C (interacción Multicampus).
**Aprendí:** a separar el dolor de la solución, y que una elección se sostiene con evidencia (encuestas, Teaching Assistants, NPS de -60).
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** —
**Siguiente paso:** `/problematiza` con la idea C.
**Retos completados:** —

### 2026-12-04 · Sesión 1 · Arranque

**Hice:** corrí `/arranque`. 12 de 12 revisiones en verde (git 2.56.1, node v26.14.0, npm 11.21.3, gh 2.106.1 con sesión, firma git, Claude Code 2.1.336, VS Code, repo y remote, .env bloqueado).
RESULTADO: TODO LISTO
**Aprendí:** qué es cada herramienta del reporte.
**Me costó:** —
**Duda para el facilitador:** —
**Commits:** —
**Siguiente paso:** llenar Nombre, Área y Mi producto en la ficha; después `/idea`.
**Retos completados:** —

