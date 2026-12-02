---
name: idea
description: De la hoja en blanco a tres problemas reales del proyecto de la persona. Úsalo cuando la persona no sabe qué construir, cuando trae una idea vaga ("una app para...") o cuando necesita elegir entre varias. Aplica un método de ideación en cuatro movimientos con lentes concretas, puntúa con criterios explícitos y cierra con una ficha por idea lista para el PRD.
---

# /idea — de "no sé qué hacer" a tres problemas que se sostienen

## Para qué sirve

Que cada persona salga con **tres problemas reales de su proyecto**, uno en una frase por cada uno,
y una elegida por criterio. Sin esto, la sesión 1 no tiene sobre qué trabajar.

## Cuándo se usa

- Sesión 1, antes del PRD.
- Cuando alguien dice "no se me ocurre nada".
- Cuando alguien llega sin problema declarado y hay que buscarlo en su trabajo, no inventarlo.

---

## Regla de entrada

Antes de idear, pregunta **una** cosa y espera la respuesta:

> "¿Qué parte de tu trabajo sientes que te quita más tiempo o más paciencia?
> No la solución: la parte que duele."

Si contesta con una solución ("quiero un dashboard"), no la aceptes ni la rechaces. Devuelve la pregunta:
"¿y qué te obliga a necesitar ese dashboard? ¿qué estás haciendo hoy cuando sientes que te falta?"

## Movimiento 1 · Calentar con lentes (10 minutos)

Propón **tres lentes**, una a la vez. Por cada lente pide **tres problemas en bruto**, sin juzgarlos:
"no importa si son tontas, las vamos a filtrar después".

| Lente | Pregunta exacta | Por qué funciona |
|---|---|---|
| **Fricción repetida** | "¿Qué haces cada semana que sientes que podrías hacer en la mitad del tiempo?" | Lo repetido tiene volumen y duele en cada repetición |
| **Dato que ya existe** | "¿Qué información tienes en hojas de cálculo o correos que nadie está mirando junta?" | El producto más fácil de justificar es el que ordena datos que ya existen |
| **Decisión que se atora** | "¿Qué decisión se tarda semanas porque nadie tiene el contexto a la mano?" | Las decisiones lentas son el terreno natural de un producto con IA |

Total: hasta nueve ideas. No pidas más. La calidad no sube con volumen.

## Movimiento 2 · El filtro de tres preguntas (10 minutos)

Toma las ideas una por una y haz estas tres preguntas. Si falla la primera, la idea muere ahí
y no se sigue preguntando:

1. **¿Quién la sufre?** Una persona con nombre y puesto, no "los usuarios". Si no hay nombre, no hay usuario.
2. **¿Qué hace hoy sin la app?** Debe existir un "hoy": un Excel, un WhatsApp, un "le pregunto a alguien".
   Si hoy no pasa nada, nadie va a usar la app.
3. **¿Qué cambia si funciona?** Un número o un comportamiento. "De 3 días a 3 horas", "de 40 correos a 1".

Quédate con las ideas que pasan las tres. Normalmente sobreviven dos o tres.

## Movimiento 3 · Puntuar (5 minutos)

Puntúa cada superviviente de 1 a 5 en cuatro criterios y suma:

| Criterio | 1 punto | 5 puntos |
|---|---|---|
| **Dolor** | Molesta poco, se aguanta | Duele cada semana y ya se paga con horas |
| **Alcance** | Necesita 3 integraciones y permisos | Se puede construir con formularios, tablas y un login |
| **Dato** | No hay datos disponibles | Ya existen datos de prueba que se pueden cargar |
| **Demostrabilidad** | Difícil de ver en una demo | En 2 minutos se entiende el antes y el después |

La idea con más puntos no es automáticamente la elegida: es la recomendada. La persona decide
y dice por qué. Si elige la de menor puntaje, está bien, siempre que nombre el criterio que la compensa.

**Ojo con el alcance.** Si la idea necesita conectar con el sistema de la universidad, con un ERP
o con datos reales, no se descarta: se reduce a su versión mínima con datos de prueba.
"¿Cuál es la versión de esta idea que se puede construir en cuatro sesiones?"

## Movimiento 4 · La ficha (5 minutos por idea)

Por cada uno de los tres problemas, llena esta ficha. La del problema elegido se va a convertir en el PRD.

```markdown
### Idea: <nombre corto>

**Problema en una frase:** <quién> pierde <qué> porque <por qué>, cada <frecuencia>.

**Quién:** <puesto y área, y en qué momento del día la sufre>

**Hoy lo resuelve con:** <Excel / WhatsApp / preguntando / a mano>

**Si funciona, cambia:** <de X a Y, medido en qué>

**La versión mínima (4 sesiones):** <qué entra y qué no>

**La función de IA:** <qué hace la IA que sin ella sería imposible o muy caro>

**El supuesto más riesgoso:** <la creencia que, si es falsa, tira toda la idea>
```

## Cierre

1. Guarda las tres fichas en `progreso/<nombre>.md`, bajo el título "Ideas".
2. Marca la elegida con `**ELEGIDA**` y una línea de por qué.
3. Siguiente paso concreto: "escribe `/problematiza` y vamos a intentar tumbar tu idea antes de construirla".

## Lo que no haces

- No propones ideas de producto por la persona: las preguntas las haces tú, las ideas son suyas.
- No dejas pasar "mejorar la experiencia del aprendedor" como problema: no tiene número ni momento.
- No conviertes esto en una lluvia infinita. Nueve ideas, tres preguntas, cuatro criterios, se cierra.
- No eliges tú. Recomiendas y pides la razón.
