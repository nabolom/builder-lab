# builder-lab

<img src="docs/assets/banner.svg" alt="builder-lab · Desarrollo de producto con IA · Equipo DIT" width="100%">

![Sesiones](https://img.shields.io/badge/sesiones-4-21524C?style=flat-square&labelColor=1B3B37)
![En vivo](https://img.shields.io/badge/en%20vivo-12%20h-64CD84?style=flat-square&labelColor=1B3B37)
![Mentor IA](https://img.shields.io/badge/mentor%20IA-9%20comandos-49A199?style=flat-square&labelColor=1B3B37)
![Sistemas](https://img.shields.io/badge/Mac%20y%20Windows-s%C3%AD-83C8BA?style=flat-square&labelColor=1B3B37)
![Estado](https://img.shields.io/badge/estado-sesi%C3%B3n%201%20%C2%B7%204%20dic-F8F1E7?style=flat-square&labelColor=21524C)

## Objetivo

Que cada persona del equipo DIT **construya, publique y explique** su propio producto digital,
usando un mentor IA que explica lo que hace y por qué.

Cuatro sesiones en vivo de 3 horas + 8 horas de práctica con un mentor IA en tu laptop.
Al final, cada persona tiene un producto publicado y sabe explicar cómo funciona cada parte.

> Cada quien construye **su** producto de punta a punta, sobre un problema real de su proyecto, y lo presenta en el Demo Day.
> El repo tiene las reglas, los retos, las plantillas y la bitácora de cada sesión.

**Lo que el programa busca dejar instalado:**

1. **Criterio de producto**: elegir la idea con el problema más caro, la métrica más clara y el supuesto más riesgoso a la vista.
2. **Capacidad de construir**: del PRD al producto publicado, pasando por pantallas, API, datos y despliegue.
3. **Comprensión real**: poder explicar cada parte del producto y por qué quedó así.
4. **Autonomía con el mentor**: saber pedirle, revisarlo y corregirlo.

---

## Qué vamos a hacer

```mermaid
flowchart LR
    A["1 · 4 dic<br/>Del problema al PRD"] --> B["2 · 11 dic<br/>Front y back"]
    B --> C["3 · 14 o 15 dic<br/>Datos y despliegue"]
    C --> D["4 · enero 2027<br/>IA y Demo Day"]
    A -.- A1["Problema real<br/>con dueño y costo"]
    A -.- A2["PRD de una página<br/>repo privado y primer PR"]
    B -.- B1["3 pantallas completas<br/>una ruta de API"]
    B -.- B2["¿IA, regla o las dos?"]
    C -.- C1["Supabase con login<br/>permisos por fila"]
    C -.- C2["URL pública en Vercel"]
    D -.- D1["Función de IA o regla<br/>Sentry y PostHog"]
    D -.- D2["Demo de 6 minutos<br/>con el equipo"]
```

Cada persona trabaja sobre **su** problema, en **su** repo privado. La propuesta completa, con fechas,
horarios y alcance, está en [la presentación del programa](docs/programa-dit.pdf).

---

## Empieza por aquí

| Si eres... | Abre |
|---|---|
| **Participante, primera vez** | [Guía de pre-work](docs/pre-work/Pre-work-Sesion-01.pdf) → crea tu cuenta de GitHub, instala, verifica y trae tres problemas reales |
| **Participante, ya instalado** | [Empieza en 3 pasos](#empieza-en-3-pasos) y escribe `/arranque` en tu mentor |
| **¿Qué vamos a hacer?** | [La propuesta completa del programa](docs/programa-dit.pdf) y el diagrama de abajo |
| **Nunca has usado GitHub** | [GitHub desde cero](docs/git-en-15-minutos.md): qué es la terminal, Git y GitHub, con videos |
| **Curioso** | [Las 4 sesiones](#las-4-sesiones) y [el glosario](programa/glosario.md) |

---

## ¿Qué hay aquí?

| Carpeta | Para qué sirve |
|---|---|
| `CLAUDE.md` / `AGENTS.md` | Las reglas del mentor IA. Tu agente las lee al abrir el repo. |
| `skills/` | Los comandos del mentor: `/arranque`, `/idea`, `/problematiza`, `/ia-o-regla`, `/prd`, `/reto`, `/explica`, `/revisa-pr`, `/cierre-semana`. |
| `programa/` | Los retos de cada sesión y el glosario. |
| `plantillas/` | PRD de una página, mapa del problema, hipótesis, bitácora, guion de demo. |
| `docs/` | La propuesta del programa, guías de instalación (Mac y Windows), GitHub desde cero y el pre-work. |
| `scripts/` | `arranque.sh` (Mac) y `arranque.ps1` (Windows): verifican tu instalación en un minuto. |
| `progreso/` | Tu bitácora. Es tuya, la actualizas con el mentor y la revisa el facilitador. |

---

## Empieza en 3 pasos

**1. Clona el repo** (necesitas Git instalado; está en la guía de pre-work):

```bash
cd ~/Documents
git clone https://github.com/nabolom/builder-lab.git
cd builder-lab
```

En Windows, usa `cd $HOME\dev` antes del `clone`.

**2. Crea tu bitácora** (una sola vez):

```bash
cp progreso/_plantilla/bitacora.md progreso/tu-nombre.md
```

Después edita `progreso/tu-nombre.md` y pon tu nombre, tu nivel y tu idea de producto.

**3. Abre el mentor IA** en la carpeta del repo:

```bash
claude          # Claude Code
# o
codex           # Codex
```

Y escribe tu primer comando:

```
/arranque
```

En Codex, el mismo comando se escribe `$arranque`.

---

## Los comandos del mentor

| Comando | Cuándo usarlo | Qué hace |
|---|---|---|
| `/arranque` | Primera vez y al inicio de cada sesión | Revisa que todo esté instalado y te ubica en el programa |
| `/ia-o-regla` | Cuando dudas si algo necesita IA | Decide qué parte es IA y qué parte es regla |
| `/idea` | Sesión 1 | Te ayuda a pasar de "no sé qué hacer" a 3 ideas de producto con problema real |
| `/problematiza` | Sesión 1 | Te pregunta una cosa a la vez hasta que tu problema sea comprobable |
| `/prd` | Sesión 1 y 4 | Convierte tu idea en un PRD de una página e historias de usuario |
| `/reto` | Entre sesiones | Te da un reto corto de Git, terminal o producto, de tu nivel |
| `/explica` | Siempre que no entiendas un cambio | Recorre el código contigo, línea por línea, y te deja partes para escribir |
| `/revisa-pr` | Antes de cada merge | Revisa secretos, permisos y datos personales en tu pull request |
| `/cierre-semana` | Al terminar la práctica | Cierra tu bitácora: qué hiciste, qué aprendiste, qué sigue |

---

## Las 4 sesiones

| Sesión | Fecha | Tema | Entregable |
|---|---|---|---|
| 01 | Vie 4 dic | Del problema al PRD | PRD de una página con dueño y evidencia + repo privado + 3 commits y un pull request |
| 02 | Vie 11 dic | Principios de front y back | 3 pantallas completas + una ruta de API, y la decisión de IA, regla o híbrido |
| 03 | Lun 14 o mar 15 dic | Supabase y Vercel | Login, datos protegidos y URL pública |
| 04 | Enero 2027 | IA, operación y Demo Day | Función de IA o regla, un rollback ejecutado y tu demo de 6 minutos |

Cada sesión usa lo que dejó lista la anterior. Front y back van antes que datos, porque la base de datos se conecta a una ruta que ya funciona. La función de IA va al final, cuando el producto ya está publicado y protegido.

---

## Las reglas de la casa

1. **El producto usa datos reales; el repositorio no.** Nada de nombres, correos o matrículas en el código ni en las capturas. Los datos de personas se conectan desde su fuente y se desarrolla con una copia de prueba.
2. **Ninguna llave en el código.** Las llaves van en las variables de entorno de Vercel. En el repo solo `.env.example`.
3. **Dos repos: tu producto y el programa.** El código vive en un repo privado creado desde [builder-producto](https://github.com/nabolom/builder-producto); `builder-lab` guarda tu PRD y tu bitácora.
4. **Todo cambio entra por pull request.** Aunque sea tuyo. Así se revisa y se aprende.
5. **IA solo donde hace falta.** Si una regla resuelve la tarea, va regla. El mentor te ayuda a decidir.
6. **Explica lo que construyes.** El mentor te va a preguntar por qué cada parte está así.
7. **Pregunta las veces que haga falta.** El mentor está para responder, a cualquier hora.

---

## ¿Te atoraste?

- Escribe `/arranque` y pega el error completo. El mentor lo lee contigo.
- Abre un issue con la plantilla **Duda** (pestaña *Issues* → *New issue*).
- El jueves previo a cada sesión hay un bloque de rescate en vivo para desbloquear instalaciones.

---

Programa interno del equipo DIT. Material de capacitación. Se puede copiar, adaptar y mejorar.
