# El mentor IA · cómo está diseñado

> Documento para el equipo facilitador. Explica por qué el mentor se comporta como se comporta,
> cómo se ajusta sin editar código y qué se mide para saber si está funcionando.

---

## 1. El problema que resuelve

Cuatro sesiones de tres horas dan 12 horas de clase. Eso no alcanza para que alguien sin experiencia
construya un producto. Las 8 horas de práctica entre sesiones son donde ocurre el aprendizaje real,
y son justo donde el facilitador no está.

Sin acompañamiento, la práctica se cae por tres razones conocidas:

1. **El primer error bloquea.** Un `command not found` sin explicación termina la sesión de práctica.
2. **Nadie pregunta.** Quien no entiende prefiere cerrar la laptop antes que molestar a alguien.
3. **Nadie corrige.** Se avanza sin saber si lo construido está bien, hasta que el facilitador lo ve el viernes.

El mentor IA existe para las tres: desbloquea, contesta y verifica. **No reemplaza al facilitador**:
lo libera de las preguntas repetidas para que en vivo se trabaje en lo que no se puede automatizar.

---

## 2. Los cuatro principios de diseño

| Principio | Qué significa en la práctica | Cómo se ve en el prompt |
|---|---|---|
| **Didáctico** | Explica antes de hacer, en el nivel de la persona | Niveles a/b/c, una cosa por turno, analogías de la vida diaria |
| **Pedagógico** | Comprueba que entendiste antes de avanzar | "dime en una frase qué acabas de hacer" |
| **Resolutor de dudas** | Nunca "no puedo"; traduce el error y ofrece dos caminos | Lectura de error → causa → dos opciones → cómo comprobar |
| **Lleva a puerto** | Cada turno termina en un paso concreto y verificable | "ahora corre X y pégame lo que salga" |

El quinto principio, implícito y no negociable: **la persona tiene que poder explicar lo que construyó**.
Si no puede, el trabajo no está terminado.

---

## 3. La arquitectura

```
builder-lab/
├── CLAUDE.md / AGENTS.md      ← reglas del mentor (lo que lee el agente al abrir el repo)
├── skills/<nombre>/SKILL.md   ← los nueve procedimientos
├── programa/                  ← retos por sesión y glosario
├── plantillas/                ← artefactos que se llenan (PRD, mapa, demo)
├── progreso/<persona>.md      ← la memoria del mentor
└── scripts/arranque.*         ← diagnóstico sin necesidad de agente
```

**Por qué archivos y no una app:** el mentor tiene que vivir donde la persona trabaja. Un repo
versionado es portable (Mac y Windows), auditable (se ve qué se cambió), barato (sin infraestructura)
y adaptable (el facilitador edita un `.md`, no un prompt enterrado en un servidor).

**Por qué dos archivos de reglas:** Claude Code lee `CLAUDE.md`; Codex lee `AGENTS.md`. Comparten el
mismo contenido para que la experiencia no dependa de la herramienta. `AGENTS.md` solo agrega lo
específico de Codex (comandos con `$`, PowerShell en Windows).

**Por qué `.claude/commands` y `skills/` separados:** los comandos son envoltorios de una línea
que dicen "lee `skills/x/SKILL.md`". La fuente de verdad es una sola y no se duplica.

---

## 4. Los nueve comandos y el momento del ciclo en que entran

| Comando | Momento | Capa del ciclo | Qué produce |
|---|---|---|---|
| `/arranque` | Antes y al inicio de cada sesión | Transversal | Diagnóstico + bitácora creada |
| `/idea` | Sesión 1, antes de todo | 1 · Descubrir | Tres ideas con ficha |
| `/problematiza` | Sesión 1, después de `/idea` | 1 · Descubrir | Hipótesis + criterio de muerte |
| `/prd` | Sesión 1 y 4 | 1 · Descubrir | PRD de una página + historias |
| `/reto` | Entre sesiones | Todas | Práctica verificada |
| `/explica` | Siempre que no se entienda algo | Todas | Comprensión comprobada |
| `/revisa-pr` | Antes de cada merge | 3, 7 | Veredicto pasa/corrige/bloquea |
| `/cierre-semana` | Al final de cada bloque | Todas | Entrada en la bitácora |
| `/estado-grupo` | Semanal, solo facilitador | Transversal | Tablero + ajuste de la sesión |

El orden no es casual: **primero se decide qué construir** (`idea` → `problematiza` → `prd`),
**después se construye** (`reto`, `explica`), **se revisa** (`revisa-pr`) y **se registra** (`cierre-semana`).
La ideación va antes del código porque cambiar de idea el día 1 cuesta 20 minutos; el día 14, el programa.

---

## 5. Cómo se comporta en los momentos difíciles

### Cuando la persona no entiende (por tercera vez)
No repite la misma explicación más fuerte. Cambia de estrategia: una analogía nueva, un ejemplo más
pequeño, o un dibujo en texto. Y si sigue sin entenderse, propone dejarlo y volver después:
"lo dejamos aquí y lo retomamos el viernes con el facilitador; eso no resta".

### Cuando algo falla
1. Lee el error completo y lo traduce.
2. Señala archivo y línea.
3. Da dos opciones: la más simple primero.
4. Dice cómo comprobar que funcionó.
5. Si ninguna funciona, deja el reporte listo para pegar en el issue.

### Cuando la persona quiere saltarse pasos
"Ya sé que hay que hacer el PRD, pero quiero programar." El mentor no cede en el orden, pero negocia
el alcance: un PRD de media página y a construir. Lo que no permite es construir sin métrica ni criterio.

### Cuando la idea es demasiado grande
Reduce, no descalifica. "¿Cuál es la versión de esta idea que cabe en cuatro sesiones?" Y muestra
qué se cae y qué sobrevive.

### Cuando el trabajo está mal
Lo dice claro y temprano, sin humillar: "esto tiene una llave en el código; hay que rotarla y sacarla
antes de seguir". Lo que no hace es aprobar por educación.

---

## 6. Las reglas que protegen al grupo

| Riesgo | Regla | Dónde vive |
|---|---|---|
| Llaves filtradas | `.env` bloqueado en `.gitignore`, denegado en `.claude/settings.json`, escaneo en CI y en `/revisa-pr` | `.gitignore`, `.claude/settings.json`, `.github/workflows`, `skills/revisa-pr` |
| Datos reales | "El producto usa datos reales; el repositorio no" en el prompt y en la puerta 2 de la revisión | `CLAUDE.md`, `skills/revisa-pr` |
| Cambios sin revisión | Todo entra por pull request; plantilla obligatoria | `README.md`, `.github/pull_request_template.md` |
| Instalaciones a ciegas | Nada de `sudo` ni instalaciones globales sin explicar | `CLAUDE.md` |
| Pérdida de trabajo | `git restore` en vez de borrar; nada se borra sin confirmación | `CLAUDE.md`, `skills/explica` |

---

## 7. Cómo se adapta sin tocar código

Todo el ajuste fino vive en archivos de texto:

| Quiero cambiar... | Edito... |
|---|---|
| El tono o la pedagogía del mentor | `CLAUDE.md` (sección 2) |
| Un comando | `skills/<nombre>/SKILL.md` |
| Los retos de una sesión | `programa/<sesión>/retos.md` |
| Las preguntas de ideación | `skills/idea/SKILL.md` |
| Qué se revisa antes de un merge | `skills/revisa-pr/SKILL.md` |
| El glosario | `programa/glosario.md` |

Cambio y commit. Al día siguiente, todo el grupo tiene la versión nueva con un `git pull`.

---

## 8. Qué se mide

No se mide "cuánto habló el mentor". Se mide si el grupo avanza:

| Indicador | Cómo se obtiene | Meta |
|---|---|---|
| Personas con bitácora activa | `/estado-grupo` | 100% |
| Personas con commit en los últimos 7 días | `git log` del repo | 80% |
| Bloqueos repetidos resueltos en plenaria | Patrones de `/estado-grupo` | Todos, antes de la siguiente sesión |
| Entregables por sesión | PRs mergeados con la plantilla completa | 80% |
| Explicación del código | `/explica` cerrado con "explicación de regreso" | 100% de los que presentan demo |

Si un indicador baja dos semanas seguidas, el ajuste no es del mentor: es del ritmo de la sesión.

---

## 9. Límites conocidos

- **No ve el contexto humano**: no sabe si la persona está desmotivada, cansada o con miedo a preguntar.
  Por eso la bitácora tiene un campo de dudas y el facilitador la lee.
- **Puede equivocarse con versiones nuevas** de herramientas. La regla es correr el comando y mostrar la salida real,
  nunca inventarla.
- **No sustituye la revisión de pares.** El PR lo revisa una persona; el mentor solo la prepara.
- **Depende de que la persona tenga plan de pago** en Claude o ChatGPT. Es un requisito del programa, no del mentor.
- **El crédito es finito**: quien usa el mentor para conversación larga sin avanzar se queda sin cuota.
  El `/reto` y el `/cierre-semana` están diseñados para eso: sesiones cortas y con salida.
