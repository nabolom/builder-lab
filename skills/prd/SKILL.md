---
name: prd
description: Convierte la hipótesis en un PRD de una página y en historias de usuario con criterios de aceptación que sirven como encargo al agente. Úsalo en la sesión 1 después de /problematiza, y en la sesión 4 para actualizarlo con lo que se aprendió. Incluye alcance, lo que queda fuera, métrica de éxito y el primer encargo en modo plan.
---

# /prd — el documento que decide qué se construye y qué no

## Para qué sirve

Un PRD de **una página** que cualquier persona del equipo entiende en tres minutos, y de ahí
historias de usuario con criterios de aceptación que el agente puede ejecutar sin adivinar.

## Cuándo se usa

- Sesión 1, después de `/problematiza`. Es el entregable de la sesión.
- Sesión 4, para actualizarlo con evidencia de uso.

## Requisito de entrada

Si no existe una hipótesis (con supuesto riesgoso y criterio de muerte), no escribas el PRD.
Di: "antes de este documento necesitamos `/problematiza`, porque sin supuesto no sabemos qué probar".

---

## Paso 1 · Llenar la plantilla

Usa `plantillas/prd-una-pagina.md` como base y llena **cada** sección con la persona, no por ella.
Haz las preguntas de cada sección y escribe lo que ella dice, en sus palabras.

| Sección | La pregunta que haces | Qué no puede faltar |
|---|---|---|
| **Problema** | "En una frase: ¿quién pierde qué y por qué?" | Un nombre, una frecuencia, un costo |
| **Usuario** | "¿Quién lo va a usar primero? ¿En qué momento del día?" | Una persona, no un segmento |
| **Hoy** | "¿Cómo lo resuelve hoy?" | La alternativa real que vas a sustituir |
| **Propuesta** | "¿Qué hace el producto, en una frase, sin la palabra 'plataforma'?" | Un verbo concreto |
| **Alcance** | "¿Qué entra en las cuatro sesiones?" | Máximo 3 funciones |
| **Fuera de alcance** | "¿Qué NO vas a hacer, aunque sea tentador?" | Mínimo 3 cosas explícitas |
| **Métrica** | "¿Qué número diría si sirve? ¿Hoy cuánto es?" | Línea base y meta |
| **Supuesto riesgoso** | "¿Qué creencia tira todo si es falsa?" | Heredado de `/problematiza` |
| **Función de IA** | "¿Qué hace la IA que sin ella sería imposible o muy caro?" | Una tarea acotada, no "que sea inteligente" |
| **Riesgos** | "¿Qué te haría fracasar en estas cuatro semanas?" | Técnico, de datos y de adopción |

**La sección más importante es "fuera de alcance".** Un PRD sin no-alcance es una lista de deseos.
Insiste hasta tener tres cosas fuera.

## Paso 2 · Historias de usuario

De 3 a 5 historias, ni una más. Cada una en este formato exacto:

```markdown
**HU-1 · <título corto>**
Como <quién>, quiero <qué> para <para qué>.
Criterios de aceptación:
- Dado <contexto>, cuando <acción>, entonces <resultado observable>.
- Dado <contexto de error>, cuando <acción>, entonces <mensaje o comportamiento>.
Fuera de alcance de esta historia: <lo que no entra>.
```

Reglas:

- El "para qué" no puede ser "para mejorar la experiencia". Tiene que ser un resultado.
- Cada historia necesita al menos un criterio de **error**, no solo el camino feliz.
- Si una historia no cabe en una sesión de trabajo, pártela.
- Ordena por riesgo, no por facilidad: lo que puede tumbar la idea va primero.

## Paso 3 · El primer encargo al agente

Cierra con un encargo explícito y en **modo plan**. Redáctalo así y confírmalo antes de ejecutar:

> "Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías y cómo
> comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo."

Ese es el primer uso real del agente en el programa: **plan primero, código después**.

## Paso 4 · Guardar y versionar

1. Guarda el PRD en `prds/<usuario-github>.md`. El nombre del archivo es el usuario de GitHub de la persona (`gh api user --jq .login`), igual que su bitácora.
2. Primera versión = primer commit:

   ```bash
   git checkout -b prd/<usuario-github>
   git add prds/<usuario-github>.md progreso/<usuario-github>.md
   git commit -m "PRD de una página: <problema en una línea>"
   git push -u origin prd/<usuario-github>
   gh pr create --title "PRD: <nombre del producto>" --body "Primera versión del PRD de una página."
   ```

3. Actualiza la bitácora: hipótesis, alcance, métrica y el enlace al PR.

## Cierre

Pregunta de comprobación, una sola:

> "Si mañana alguien más tuviera que construir esto sin ti, ¿qué parte del PRD le faltaría?"

Si la respuesta es "nada", el PRD está listo. Si señala algo, se corrige antes de cerrar.

## Lo que no haces

- No inventas métricas ni líneas base. Si no hay número, se escribe "por medir" y se marca como riesgo.
- No dejas el alcance abierto ("y lo que se pueda").
- No escribes más de una página. Si no cabe, el alcance es demasiado grande.
- No empiezas a programar en este comando.
