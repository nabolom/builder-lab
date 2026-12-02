# Plan maestro · Desarrollo de producto con IA · Equipo DIT

**Versión 1.1 · 2 de diciembre de 2026**
Cuatro sesiones en vivo de 3 h + 8 h de práctica con mentor IA. Cada persona construye y publica un producto que resuelve **un problema real de su proyecto**, y lo presenta en el Demo Day.

---

## 1. Qué tiene que pasar para que el programa funcione

| Resultado | Cómo se comprueba | Dónde |
|---|---|---|
| Cada persona tiene un producto publicado | URL de Vercel funcionando en el Demo Day | Sesión 4 |
| Cada persona explica su producto | Demo de 6 min con guion y preguntas | Sesión 4 |
| El grupo entiende el ciclo completo | Puede ubicar cualquier tema en las 8 capas | Sesión 4 |
| La organización puede conversar con TD y proveedores con criterio | El problema elegido tiene dueño y el PRD queda versionado | Durante el programa |

**Criterio de éxito del programa:** el 80% del grupo termina con producto publicado, demo hecha y PRD versionado.
El 20% restante, como mínimo, con PRD y producto en preview.

---

## 2. Las personas

- **Perfil:** innovación, producto, growth, diseño y datos. Nivel inicial, sin experiencia programando.
- **Modalidad:** individual. Cada persona elige un problema de su propio proyecto y construye su producto.
- **Sistemas:** Mac y Windows en proporción similar. La guía y los scripts existen para los dos.
- **Niveles declarados** (se preguntan en el pre-work): `a` nunca abrió la terminal · `b` la abrió alguna vez · `c` la usa de vez en cuando.
- **Parejas de revisión:** rotan en cada sesión y **siempre cruzan niveles** (c revisa a a). No se construye en pareja; se revisa en pareja.
- **Regla de oro:** nadie presenta algo que no pueda explicar, y cada problema elegido tiene un dueño con nombre en la organización.

---

## 3. Las reglas de juego (se presentan en la sesión 1, minuto 3)

1. **El producto usa datos reales; el repositorio no.** Ni nombres, ni correos, ni matrículas en el código, los commits, los screenshots o los pull requests. Para desarrollar se usa una copia anonimizada.
2. **Ninguna llave en el código.** Van en las variables de entorno de Vercel. En el repo solo `.env.example`.
3. **Dos repos.** `builder-lab` guarda el PRD y la bitácora; el código vive en un repo privado por producto, creado desde la plantilla.
4. **Todo entra por pull request,** aunque sea tuyo, y `/revisa-pr` lo revisa antes del merge.
5. **Explica lo que construyes.** El mentor pregunta por qué cada parte está así.
6. **Un problema a la vez:** resolver, verificar, seguir.

---

## 4. El sistema: cómo encajan las piezas

```
PRE-WORK (45-60 min)          SESIÓN EN VIVO (3 h)         PRÁCTICA (2-3 h)
instalar + verificar    →     construir en parejas   →     retos con el mentor IA
3 ideas de producto           entregable de la sesión       bitácora + PR revisado
        ↓                             ↓                              ↓
   /arranque                    /idea /prd /explica            /reto /revisa-pr /cierre-semana
                                        ↓
                              /estado-grupo (facilitador, semanal)
```

- **Repos:** `github.com/nabolom/builder-lab` (público) con reglas, retos, plantillas, PRD y bitácoras. El código de cada producto vive en un repo privado por persona, creado desde la plantilla.
- **Mentor IA:** Claude Code o Codex leyendo `CLAUDE.md` / `AGENTS.md`. Nueve comandos.
- **Bitácora:** `progreso/<nombre>.md`, con el enlace al repo privado del producto. Es la fuente del tablero del facilitador.
- **Facilitador:** lee `/estado-grupo` antes de cada sesión y ajusta el arranque de la siguiente.

**Reparto de las 8 h con el mentor IA:** 2 h después de la sesión 1 · 3 h después de la 2 · 3 h después de la 3. La sesión 4 cierra con `/cierre-semana` y el facilitador revisa con `/estado-grupo`.

---

## 5. Pre-work por sesión

| Sesión | Qué se pide | Fecha límite | Evidencia |
|---|---|---|---|
| **S1 · 4 dic** | Crear cuenta de GitHub, instalar (Git, Node, `gh`, VS Code, mentor), declarar plan de IA, clonar repo, verificar, traer 3 problemas reales con evidencia | **Jue 3 dic, 18:00** | Formulario en `prework-dit.netlify.app`: usuario de GitHub, reporte de `arranque` y 3 problemas |
| **S2 · 11 dic** | Cuenta de Figma; PRD actualizado tras la práctica; el producto corriendo en local | Mié 10 dic, 18:00 | PRD en `docs/prd/` + captura de `npm run dev` |
| **S3 · 14/15 dic** | CLI de Supabase y de Vercel; cuenta de Supabase; entrar a Vercel con GitHub | Vie 11 dic (tras la sesión 2) | `supabase --version`, `vercel --version`, captura de la cuenta |
| **S4 · enero** | Consola de la API de Claude con llave y crédito; Sentry y PostHog (planes gratuitos); guion de demo a medias | 5 días antes | Captura del límite de gasto + guion en `plantillas/guion-demo.md` |

**Bloque de rescate:** jueves previo a cada sesión, 17:00–18:30, en vivo. Quien no llega, entra y se desbloquea en 20 minutos.

---

## 6. Sesión 1 · Del problema al PRD · viernes 4 dic · 9:00–12:00

**Entregable:** PRD de una página con dueño y evidencia + repo privado creado desde la plantilla + 3 commits y un pull request.
**Capas del ciclo:** 1 · Descubrir. Herramientas transversales: terminal, Git y agente.

| Hora | Min | Bloque | Objetivo del bloque | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 8 | **Apertura y contrato** | Que el grupo sepa qué va a tener al final del día y cómo se trabaja | Encuadre de 3 min: el recorrido del programa y el entregable de hoy. Las 6 reglas de juego. Pregunta al grupo: "¿qué quieres que exista el viernes a las 12?" | Proyector, repo abierto |
| 9:08 | 25 | **Selección del problema** | Que cada persona elija un problema real de su proyecto, no una idea inventada | 3 min: qué hace válido a un problema (tiene dueño, ocurre seguido, cuesta horas o errores, se puede medir). 10 min: cada quien pone sus 3 problemas del pre-work en la ficha, con la evidencia que tenga. 6 min: filtro de cinco preguntas (¿tiene dueño? ¿cuánto cuesta? ¿cabe en tres sesiones? ¿hay acceso a los datos? ¿se puede medir el antes?). 6 min: cada quien se queda con un problema y una razón | Plantilla `plantillas/mapa-del-problema.md`, post-its o FigJam |
| 9:33 | 32 | **Problema y mapeo** | Que el problema quede escrito como recorrido real, con números | 12 min individual: llenar el mapa del problema (pasos, herramientas, dónde se pierde información, costo). 10 min en parejas: cada uno cuenta su mapa; el otro solo pregunta "¿cuándo fue la última vez?" y "¿qué hiciste?" (5 min cada uno). 10 min: marcar el supuesto más riesgoso y escribir el criterio de muerte | Plantilla impresa o digital |
| 10:05 | 20 | **Pausa** | Bajar energía y volver con foco | Café. El facilitador revisa en silencio quién no tiene problema elegido y se sienta 2 min con esa persona | — |
| 10:25 | 35 | **PRD y spec** | Que exista el documento que decide qué se construye, qué no y con qué tecnología | 5 min: anatomía del PRD de una página (problema, dueño, evidencia, alcance, **fuera de alcance**, métrica, supuesto, IA o regla). 20 min individual: llenarlo con la plantilla. 10 min: bajar a 3 historias de usuario con criterios de aceptación y un criterio de error por historia | `plantillas/prd-una-pagina.md` |
| 11:00 | 7 | **Revisión cruzada** | Detectar PRDs que otro no podría construir | En parejas, una sola pregunta: "si mañana otro tuviera que construir esto sin ti, ¿qué le falta?" Se anota y se corrige después | — |
| 11:07 | 48 | **Repos, Git y primer PR** | Que cada persona salga con su repo privado, la bitácora y un PR abierto | 8 min: `/arranque` en vivo, con el reporte proyectado; quien tenga un fallo se sienta con su pareja de revisión. 10 min: crear el repo privado desde la plantilla y clonar `builder-lab`. 10 min: bitácora y commit del PRD en `builder-lab`. 10 min: rama, push y `gh pr create` en el repo privado. 10 min: primer encargo al agente en **modo plan** (HU-1): plan, revisión y aprobación | Plantilla, `gh`, mentor abierto |
| 11:55 | 5 | **Cierre** | Dejar claro qué sigue y qué se practica | Cada quien escribe en su bitácora el siguiente paso de 20 minutos. Se anuncian las 2 h de práctica y el reto de arranque (`/reto`) | Bitácora |

**Señales de que la sesión salió bien:** todos tienen un problema elegido con dueño y costo · todos tienen PRD con "fuera de alcance" · todos tienen un PR abierto (aunque sea mínimo) · nadie se fue sin saber qué hacer después.

**Plan B:**
- Si el 30% no pudo instalar: se recorta el bloque de PRD a 20 min y los 15 min liberados se van a `/arranque` en parejas. El PRD se termina en la práctica.
- Si el grupo llega sin problemas declarados: el bloque de selección sube a 40 min y el mapa del problema se hace en casa con `/problematiza`.
- Si hay 4 horas disponibles (versión extendida): se agrega un bloque de 45 min de "PRD a historias + primer encargo en modo plan" y el cierre sube a 10 min.

---

## 7. Sesión 2 · Principios de front y back · viernes 11 dic · 9:00–12:00

**Entregable:** 3 pantallas navegables + una ruta de API con datos de ejemplo.
**Capas del ciclo:** 2 · Diseñar · 5 · Frontend · 4 · Backend y APIs.

| Hora | Min | Bloque | Objetivo | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 10 | **Apertura y estado** | Retomar el hilo y resolver lo que quedó trabado | Tablero de `/estado-grupo`: tres logros y dos bloqueos repetidos. Se resuelven en plenaria, no uno a uno | Proyector |
| 9:10 | 15 | **IA, regla o híbrido** | Que cada persona decida qué parte de su producto necesita un modelo y qué parte es lógica | 15 min: tres ejemplos en vivo (un cálculo de horarios que se resuelve con reglas, un resumen de textos que pide IA, un caso mixto que clasifica con IA y valida con reglas). Cada quien anota en su PRD qué parte de su producto es IA, qué parte es regla y qué parte es híbrida, y por qué | PRD de cada persona |
| 9:25 | 20 | **Cómo funciona una app web** | Que el grupo pueda ubicar cada parte del producto en el diagrama y en el repo | 15 min: el viaje de un clic (navegador → servidor → API → base de datos), dibujado en vivo. 10 min: recorrer el repo de Next.js y señalar dónde vive cada capa. 10 min: cada quien dibuja su producto en las cuatro cajas y marca dónde está su función de IA | Diagrama impreso, repo |
| 9:45 | 50 | **Frontend** | Que existan 3 pantallas navegables y completas, primero para móvil | 10 min: diseño en Figma o Claude Design (3 pantallas: entrada, acción principal, resultado) con estados vacío, cargando y error. 30 min: el agente construye con React y Tailwind; la persona revisa cada diff con `/explica` antes de integrar. 10 min: en parejas, revisión del diff y prueba en vista móvil | Figma, repo |
| 10:35 | 20 | **Pausa** | — | Café. El facilitador anota quién no tiene las 3 pantallas para sentarse con esa persona en el bloque siguiente | — |
| 10:55 | 50 | **Backend y APIs** | Que el producto tenga una ruta que recibe y devuelve JSON | 10 min: qué es un endpoint (la ventanilla) y qué es un secreto (la llave que no se deja sobre la mesa). 25 min: crear `app/api/.../route.ts`, probar en navegador, devolver datos de ejemplo. 15 min: conectar una pantalla a la ruta y ver el JSON en pantalla | Repo, `.env.example` |
| 11:45 | 25 | **Secretos y revisión** | Que nadie suba una llave y que el flujo de PR quede automático | 10 min: `.env` vs `.env.example`; qué pasa si una llave se filtra (se rota, no se borra). 15 min: `/revisa-pr` sobre el PR de la pareja, con las seis puertas | Repo, CI del repo |
| 12:10 | 10 | **Cierre** | Dejar la práctica encaminada | `/cierre-semana` en vivo. Se anuncia la práctica de 3 h: `/reto` de la sesión 2 y `/explica` de cada diff | Bitácora |

**Señales de éxito:** las 3 pantallas abren en móvil · la ruta devuelve JSON · ningún `.env` en el PR · cada persona explicó un archivo de su código.

---

## 8. Sesión 3 · Supabase y Vercel · lunes 14 o martes 15 dic · 9:00–12:00

**Entregable:** producto con login y datos protegidos, publicado en una URL de Vercel.
**Capas del ciclo:** 3 · Datos · 7 · Desplegar.

| Hora | Min | Bloque | Objetivo | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 10 | **Apertura y estado** | Llegar con el producto corriendo | Tablero. Revisión rápida: ¿todos tienen las 3 pantallas y la ruta? Quien no, trabaja en pareja con quien sí | Proyector |
| 9:10 | 50 | **Datos en Supabase** | Que las tablas existan, con relaciones y migración versionada | 10 min: diseñar tablas en papel (nombre, columnas, tipos, llave primaria, de quién es cada fila). 20 min: crear el proyecto, la migración y las tablas con el CLI. 20 min: cargar datos ficticios variados (normal, vacío, extremo) | Supabase, CLI |
| 10:00 | 50 | **Login y permisos por fila** | Que un usuario no pueda ver los datos de otro | 15 min: activar login y crear dos usuarios ficticios. 15 min: activar RLS y la política `auth.uid() = user_id`. 20 min: la prueba clave — entrar con A, contar filas; entrar con B, contar filas; si son iguales, algo está mal | Supabase |
| 10:50 | 20 | **Pausa** | — | Café. El facilitador verifica en silencio que nadie tenga RLS desactivado | — |
| 11:10 | 60 | **Despliegue en Vercel** | Que cada producto viva en una URL pública y segura | 15 min: conectar el repo a Vercel y configurar variables de entorno. 20 min: desplegar `main` y probar el login en incógnito. 15 min: preview por pull request. 10 min: rollback de práctica | Vercel |
| 12:10 | 10 | **Cierre** | Cerrar con evidencia | `/cierre-semana`. Se anuncia la práctica de 3 h: `/revisa-pr` antes de cada merge y la lista de pendientes para la sesión 4 | Bitácora |

**Señales de éxito:** cada producto tiene URL pública · el login funciona en incógnito · dos usuarios ven números distintos de filas · ninguna llave en el repo.

**Riesgo principal:** que RLS quede mal configurado y nadie lo note. Por eso la prueba con dos usuarios es obligatoria y se documenta con captura.

---

## 9. Sesión 4 · IA, operación y Demo Day · enero 2027 · 9:00–12:00

**Entregable:** producto en producción, un rollback ejecutado y la demo del Demo Day.
**Capas del ciclo:** 6 · Función de IA · 8 · Operar y medir · 7 · Desplegar.

| Hora | Min | Bloque | Objetivo | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 10 | **Apertura y estado** | Saber quién llega con producto publicado | Tablero final. Se confirman parejas y orden de demos | Proyector |
| 9:10 | 50 | **Función de IA** | Que la IA haga una tarea acotada, medida y con costo conocido | 10 min: anatomía de un prompt de sistema (rol, tarea, formato, qué hacer si falta información). 20 min: conectar la API de Claude a la función del PRD. 20 min: calcular costo por llamada y por mil llamadas; poner límite de gasto | Consola de la API |
| 10:00 | 50 | **Operar y medir** | Que el producto deje evidencia de lo que pasa | 15 min: Sentry instalado y un error provocado a propósito, encontrado y corregido. 20 min: PostHog con el evento de la métrica de éxito y un embudo con números reales. 15 min: rollback en vivo, cronometrado | Sentry, PostHog, Vercel |
| 10:50 | 20 | **Pausa** | — | Café. Ensayo rápido de la demo de quien presenta primero | — |
| 11:10 | 60 | **Demo Day** | Que cada persona cuente su producto y qué decisión permite tomar | 6 min por persona (10–12 personas): problema real y su dueño, antes, producto en vivo, IA o regla, evidencia, siguiente paso. 1 min de preguntas por demo, siempre la misma: "¿qué harías si esto no funciona?" | Guion de demo, proyector |
| 12:10 | 10 | **Retro del programa** | Cerrar el ciclo y dejar el siguiente paso | `/cierre-semana` de todos. Retro en tres preguntas: qué funcionó, qué no, qué se lleva al trabajo. El facilitador cierra con `/estado-grupo` final | Bitácora |

**Señales de éxito:** todos los productos abren en incógnito · todos los demos explican una decisión, no solo pantallas · todos tienen al menos un error visto en Sentry y un evento en PostHog.

**Demo Day cerrado al equipo:** sin audiencia externa ni grabación. El jurado es el facilitador y dos personas del grupo.

**Riesgo principal:** que las demos se conviertan en recorridos de pantallas. El guion de demo es obligatorio y se revisa antes de la pausa.

---

## 10. Rúbricas de entregables

Se evalúan en tres niveles: **cumple** (2), **cumple parcial** (1), **no cumple** (0). No se califica a la persona: se califica el artefacto.

### Sesión 1 · PRD + repo
| Criterio | Cumple |
|---|---|
| Problema en una frase con quién y frecuencia | Se lee en una línea y tiene nombre y número |
| Dueño y evidencia | Una persona con nombre en la organización y al menos un dato de costo o frecuencia |
| Fuera de alcance | Al menos 3 cosas explícitas |
| Métrica | Línea base (o "por medir") y umbral |
| Historias de usuario | 3 historias, cada una con criterio de error |
| Repo | 3 commits con mensaje claro y un PR abierto |

### Sesión 2 · Pantallas + API
| Criterio | Cumple |
|---|---|
| 3 pantallas navegables | Se recorren en móvil sin romperse |
| Ruta de API | Devuelve JSON y se consume desde una pantalla |
| Secretos | Ninguna llave en el código; `.env` fuera del repo |
| Comprensión | La persona explica un archivo del diff |

### Sesión 3 · Datos + despliegue
| Criterio | Cumple |
|---|---|
| Tablas y migración | Versionada y aplicada |
| Datos de prueba | Variados y realistas, sin personas reales |
| RLS | Dos usuarios ven filas distintas, con captura |
| URL pública | Login funciona en incógnito |

### Sesión 4 · IA + operación + Demo Day
| Criterio | Cumple |
|---|---|
| Función de IA o regla | Tarea acotada, con prompt de sistema o lógica explícita, y costo calculado |
| Sentry | Un error real detectado y corregido |
| PostHog | Evento de la métrica y embudo con números |
| Rollback | Ejecutado y cronometrado |
| Demo | 6 min, con problema real, dueño, antes, producto, evidencia y decisión |

---

## 11. Riesgos y planes B

| Riesgo | Probabilidad | Plan B |
|---|---|---|
| Personas sin permisos de administrador | Media | Pre-work lo detecta el día 1; TD gestiona o se usa laptop personal |
| Planes gratuitos de Claude/ChatGPT | Media | Aviso en el pre-work; alternativa: práctica en parejas con una cuenta compartida |
| Windows con problemas de PATH | Media | Script `.ps1` propio, guía específica y bloque de rescate |
| Falta de problemas declarados | Media | Bloque de selección extendido, `/idea` en vivo y lista de problemas por área |
| Proyecto demasiado grande para tres sesiones | Alta | Filtro de cinco preguntas y recorte a una pantalla en el PRD |
| Datos personales en el repo o en una captura | Media | Regla 1 del programa y `/revisa-pr` bloquea el merge |
| RLS mal configurado sin que nadie lo note | Media | Prueba obligatoria con dos usuarios y captura |
| Demos que se convierten en recorridos de pantallas | Alta | Guion obligatorio y ensayo antes de la pausa |
| Deserción entre sesiones | Media | Bitácora + `/estado-grupo` + mensaje directo a quien lleva dos semanas sin actividad |

---

## 12. Decisiones abiertas

1. Fecha exacta de la sesión 4 (enero 2027) y si se recupera el formato de 4 h.
2. Fecha de la sesión 3 (lunes 14 o martes 15 de diciembre).
3. Canal del grupo (WhatsApp, Teams o Slack) para el rescate y las dudas entre sesiones.
4. Número exacto de participantes: define si las demos son de 6 o de 4 minutos.

**Resueltas:** repos privados por producto (sí) · trabajo individual · Demo Day cerrado al equipo · cada persona paga su plan de IA · el pre-work es el formulario en línea.
