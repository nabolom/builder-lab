# Plan maestro · Desarrollo de producto con IA · Equipo DIT

**Versión 1.0 · 2 de diciembre de 2026**
Cuatro sesiones en vivo de 3 h + 8 h de práctica con mentor IA. Cada persona construye y publica su producto.

---

## 1. Qué tiene que pasar para que el programa funcione

| Resultado | Cómo se comprueba | Dónde |
|---|---|---|
| Cada persona tiene un producto publicado | URL de Vercel funcionando en la sesión 4 | Sesión 4 |
| Cada persona explica su producto | Demo de 5 min con guion y preguntas | Sesión 4 |
| El grupo entiende el ciclo completo | Puede ubicar cualquier tema en las 8 capas | Sesión 4 |
| La organización puede conversar con TD y proveedores con criterio | Los PRD y las demos se comparten con TD | Después del programa |

**Criterio de éxito del programa:** el 80% del grupo termina con producto publicado, demo hecha y PRD versionado.
El 20% restante, como mínimo, con PRD y producto en preview.

---

## 2. Las personas

- **Perfil:** innovación, producto, growth, diseño y datos. Nivel inicial, sin experiencia programando.
- **Sistemas:** Mac y Windows en proporción similar. La guía y los scripts existen para los dos.
- **Niveles declarados** (se preguntan en el pre-work): `a` nunca abrió la terminal · `b` la abrió alguna vez · `c` la usa de vez en cuando.
- **Parejas:** rotan en cada sesión y **siempre cruzan niveles** (c revisa a a). Nunca dos personas bloqueadas en el mismo tema: se hunden juntas.
- **Regla de oro:** nadie presenta algo que no pueda explicar.

---

## 3. Las reglas de juego (se presentan en la sesión 1, minuto 3)

1. Datos ficticios siempre: ni un nombre, correo o matrícula real.
2. Ninguna llave en el código: van en `.env`, bloqueado por `.gitignore`.
3. Todo entra por pull request, aunque sea tuyo.
4. Si no lo puedes explicar, no está terminado.
5. Preguntar no es molestar: el mentor IA existe para eso.
6. Un problema a la vez: resolver, verificar, seguir.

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

- **Repo:** `github.com/nabolom/builder-lab` (público). Ahí viven reglas, retos, plantillas y bitácoras.
- **Mentor IA:** Claude Code o Codex leyendo `CLAUDE.md` / `AGENTS.md`. Nueve comandos.
- **Bitácora:** `progreso/<nombre>.md`. Es la fuente del tablero del facilitador.
- **Facilitador:** lee `/estado-grupo` antes de cada sesión y ajusta el arranque de la siguiente.

**Reparto de las 8 h con el mentor IA:** 2 h después de la sesión 1 · 3 h después de la 2 · 3 h después de la 3. La sesión 4 cierra con `/cierre-semana` y el facilitador revisa con `/estado-grupo`.

---

## 5. Pre-work por sesión

| Sesión | Qué se pide | Fecha límite | Evidencia |
|---|---|---|---|
| **S1 · 4 dic** | Instalar (Git, Node, `gh`, VS Code, mentor), cuentas de GitHub y plan de Claude/ChatGPT, permisos de admin, clonar repo, verificar, traer 3 ideas | **Jue 3 dic, 18:00** | Respuesta al correo con la salida de `arranque` + 3 ideas |
| **S2 · 11 dic** | Cuenta de Figma; PRD actualizado tras la práctica; el producto corriendo en local | Mié 10 dic, 18:00 | PRD en `docs/prd/` + captura de `npm run dev` |
| **S3 · 14/15 dic** | CLI de Supabase y de Vercel; cuenta de Supabase; entrar a Vercel con GitHub | Vie 11 dic (tras la sesión 2) | `supabase --version`, `vercel --version`, captura de la cuenta |
| **S4 · enero** | Consola de la API de Claude con llave y crédito; Sentry y PostHog (planes gratuitos); guion de demo a medias | 5 días antes | Captura del límite de gasto + guion en `plantillas/guion-demo.md` |

**Bloque de rescate:** jueves previo a cada sesión, 17:00–18:30, en vivo. Quien no llega, entra y se desbloquea en 20 minutos.

---

## 6. Sesión 1 · Del problema al PRD · viernes 4 dic · 9:00–12:00

**Entregable:** PRD de una página + repositorio con 3 commits y un pull request.
**Capas del ciclo:** 1 · Descubrir. Herramientas transversales: terminal, Git y agente.

| Hora | Min | Bloque | Objetivo del bloque | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 8 | **Apertura y contrato** | Que el grupo sepa qué va a tener al final del día y cómo se trabaja | Encuadre de 3 min: el recorrido del programa y el entregable de hoy. Las 6 reglas de juego. Pregunta al grupo: "¿qué quieres que exista el viernes a las 12?" | Proyector, repo abierto |
| 9:08 | 25 | **Ideación y selección** | Que cada persona elija una idea por criterio, no por gusto | 3 min: los tres lentes (fricción repetida, dato que ya existe, decisión que se atora). 10 min: cada quien escribe hasta 3 ideas de su pre-work en la ficha. 6 min: filtro de tres preguntas (quién, qué hace hoy, qué cambia). 6 min: puntuación 1–5 en dolor, alcance, dato y demostrabilidad. Cierra cada quien con una idea elegida y una razón | Plantilla `plantillas/mapa-del-problema.md`, post-its o FigJam |
| 9:33 | 32 | **Problema y mapeo** | Que el problema quede escrito como recorrido real, no como opinión | 12 min individual: llenar el mapa del problema (pasos, herramientas, dónde se pierde información, costo). 10 min en parejas: cada uno cuenta su mapa; el otro solo pregunta "¿cuándo fue la última vez?" y "¿qué hiciste?" (5 min cada uno). 10 min: marcar el supuesto más riesgoso y escribir el criterio de muerte | Plantilla impresa o digital |
| 10:05 | 20 | **Pausa** | Bajar energía y volver con foco | Café. El facilitador revisa en silencio quién no tiene idea elegida y se sienta 2 min con esa persona | — |
| 10:25 | 35 | **PRD y spec** | Que exista el documento que decide qué se construye y qué no | 5 min: anatomía del PRD de una página (problema, usuario, alcance, **fuera de alcance**, métrica, supuesto, función de IA). 20 min individual: llenarlo con la plantilla. 10 min: bajar a 3 historias de usuario con criterios de aceptación y un criterio de error por historia | `plantillas/prd-una-pagina.md` |
| 11:00 | 7 | **Revisión cruzada** | Detectar PRDs que otro no podría construir | En parejas, una sola pregunta: "si mañana otro tuviera que construir esto sin ti, ¿qué le falta?" Se anota y se corrige después | — |
| 11:07 | 48 | **Terminal, Git y PR** | Que cada persona salga con repo, 3 commits y un PR abierto | 8 min: `/arranque` en vivo, con el reporte proyectado; quien tenga un fallo se sienta con su pareja. 10 min: clonar el repo, crear la bitácora, primer commit del PRD. 10 min: segundo y tercer commit (mapa del problema e historias). 10 min: rama, push y `gh pr create`. 10 min: primer encargo al agente en **modo plan** (HU-1): plan, revisión y aprobación | Repo, `gh`, mentor abierto |
| 11:55 | 5 | **Cierre** | Dejar claro qué sigue y qué se practica | Cada quien escribe en su bitácora el siguiente paso de 20 minutos. Se anuncian las 2 h de práctica y el reto de arranque (`/reto`) | Bitácora |

**Señales de que la sesión salió bien:** todos tienen idea elegida y problema en una frase · todos tienen PRD con "fuera de alcance" · todos tienen un PR abierto (aunque sea mínimo) · nadie se fue sin saber qué hacer después.

**Plan B:**
- Si el 30% no pudo instalar: se recorta el bloque de PRD a 20 min y los 15 min liberados se van a `/arranque` en parejas. El PRD se termina en la práctica.
- Si el grupo llega sin ideas: la ideación sube a 40 min y el mapa del problema se hace en casa con `/problematiza`.
- Si hay 4 horas disponibles (versión extendida): se agrega un bloque de 45 min de "PRD a historias + primer encargo en modo plan" y el cierre sube a 10 min.

---

## 7. Sesión 2 · Principios de front y back · viernes 11 dic · 9:00–12:00

**Entregable:** 3 pantallas navegables + una ruta de API con datos de ejemplo.
**Capas del ciclo:** 2 · Diseñar · 5 · Frontend · 4 · Backend y APIs.

| Hora | Min | Bloque | Objetivo | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 10 | **Apertura y estado** | Retomar el hilo y resolver lo que quedó trabado | Tablero de `/estado-grupo`: tres logros y dos bloqueos repetidos. Se resuelven en plenaria, no uno a uno | Proyector |
| 9:10 | 35 | **Cómo funciona una app web** | Que el grupo pueda ubicar cada parte del producto en el diagrama y en el repo | 15 min: el viaje de un clic (navegador → servidor → API → base de datos), dibujado en vivo. 10 min: recorrer el repo de Next.js y señalar dónde vive cada capa. 10 min: cada quien dibuja su producto en las cuatro cajas y marca dónde está su función de IA | Diagrama impreso, repo |
| 9:45 | 50 | **Frontend** | Que existan 3 pantallas navegables, primero para móvil | 10 min: diseño en Figma o Claude Design (3 pantallas: entrada, acción principal, resultado). 30 min: el agente construye con React y Tailwind; la persona revisa cada diff con `/explica` antes de integrar. 10 min: en parejas, revisión del diff y prueba en vista móvil | Figma, repo |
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

## 9. Sesión 4 · IA, operación y demo · enero 2027 · 9:00–12:00

**Entregable:** producto en producción, un rollback ejecutado y su demo.
**Capas del ciclo:** 6 · Función de IA · 8 · Operar y medir · 7 · Desplegar.

| Hora | Min | Bloque | Objetivo | Qué se hace | Materiales |
|---|---|---|---|---|---|
| 9:00 | 10 | **Apertura y estado** | Saber quién llega con producto publicado | Tablero final. Se confirman parejas y orden de demos | Proyector |
| 9:10 | 50 | **Función de IA** | Que la IA haga una tarea acotada, medida y con costo conocido | 10 min: anatomía de un prompt de sistema (rol, tarea, formato, qué hacer si falta información). 20 min: conectar la API de Claude a la función del PRD. 20 min: calcular costo por llamada y por mil llamadas; poner límite de gasto | Consola de la API |
| 10:00 | 50 | **Operar y medir** | Que el producto deje evidencia de lo que pasa | 15 min: Sentry instalado y un error provocado a propósito, encontrado y corregido. 20 min: PostHog con el evento de la métrica de éxito y un embudo con números reales. 15 min: rollback en vivo, cronometrado | Sentry, PostHog, Vercel |
| 10:50 | 20 | **Pausa** | — | Café. Ensayo rápido de la demo de quien presenta primero | — |
| 11:10 | 60 | **Demo y decisión** | Que cada persona cuente su producto y qué decisión permite tomar | 5 min por persona (10–12 personas): problema, antes, producto en vivo, función de IA, evidencia, siguiente paso. 1 min de preguntas por demo, siempre la misma: "¿qué harías si esto no funciona?" | Guion de demo, proyector |
| 12:10 | 10 | **Retro del programa** | Cerrar el ciclo y dejar el siguiente paso | `/cierre-semana` de todos. Retro en tres preguntas: qué funcionó, qué no, qué se lleva al trabajo. El facilitador cierra con `/estado-grupo` final | Bitácora |

**Señales de éxito:** todos los productos abren en incógnito · todos los demos explican una decisión, no solo pantallas · todos tienen al menos un error visto en Sentry y un evento en PostHog.

**Riesgo principal:** que las demos se conviertan en recorridos de pantallas. El guion de demo es obligatorio y se revisa antes de la pausa.

---

## 10. Rúbricas de entregables

Se evalúan en tres niveles: **cumple** (2), **cumple parcial** (1), **no cumple** (0). No se califica a la persona: se califica el artefacto.

### Sesión 1 · PRD + repo
| Criterio | Cumple |
|---|---|
| Problema en una frase con quién y frecuencia | Se lee en una línea y tiene nombre y número |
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
| Datos ficticios | Variados, sin datos reales |
| RLS | Dos usuarios ven filas distintas, con captura |
| URL pública | Login funciona en incógnito |

### Sesión 4 · IA + operación + demo
| Criterio | Cumple |
|---|---|
| Función de IA | Tarea acotada, con prompt de sistema y costo calculado |
| Sentry | Un error real detectado y corregido |
| PostHog | Evento de la métrica y embudo con números |
| Rollback | Ejecutado y cronometrado |
| Demo | 5 min, con problema, antes, producto, evidencia y decisión |

---

## 11. Riesgos y planes B

| Riesgo | Probabilidad | Plan B |
|---|---|---|
| Personas sin permisos de administrador | Media | Pre-work lo detecta el día 1; TD gestiona o se usa laptop personal |
| Planes gratuitos de Claude/ChatGPT | Media | Aviso en el pre-work; alternativa: práctica en parejas con una cuenta compartida |
| Windows con problemas de PATH | Media | Script `.ps1` propio, guía específica y bloque de rescate |
| Falta de ideas en el grupo | Baja (hay pre-work) | Bloque de ideación extendido con `/idea` en vivo |
| RLS mal configurado sin que nadie lo note | Media | Prueba obligatoria con dos usuarios y captura |
| Demos que se convierten en recorridos de pantallas | Alta | Guion obligatorio y ensayo antes de la pausa |
| Deserción entre sesiones | Media | Bitácora + `/estado-grupo` + mensaje directo a quien lleva dos semanas sin actividad |

---

## 12. Decisiones abiertas

1. Fecha exacta de la sesión 4 (enero 2027) y si se recupera el formato de 4 h.
2. Si el repo se queda en la cuenta personal o se transfiere a una organización de Collective/Tecmilenio.
3. Canal del grupo (WhatsApp, Teams o Slack) para el rescate y las dudas entre sesiones.
4. Si el formulario de pre-work es Google Forms o la respuesta al correo.
5. Número exacto de participantes (define el tiempo de demos: 5 min × N).
