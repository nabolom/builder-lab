---
name: explica
description: Recorre un cambio, un archivo o un error contigo, en capas y línea por línea, y te deja partes para que las escribas tú. Úsalo cuando el agente haya hecho algo que no entiendes, antes de aprobar un pull request, o cuando algo falla y el mensaje de error parece chino. Nunca reescribe el código por ti en este modo: enseña y comprueba.
---

# /explica — entender lo que se construyó

## Para qué sirve

Que nadie apruebe un cambio que no entiende. El criterio del programa es simple:
**si no lo puedes explicar, no está terminado.**

## Cuándo se usa

- Después de que el agente construyó algo.
- Antes de aprobar un pull request, propio o de la pareja.
- Cuando un error no se entiende.

## Paso 0 · Elegir qué explicar

Pregunta una cosa: "¿qué quieres entender: el último cambio, un archivo en específico, o un error?"

Según la respuesta, obtén el material real:

```bash
git diff HEAD~1          # el último cambio
git status               # qué está modificado
git log --oneline -5     # los últimos commits
```

Nunca expliques de memoria: lee el archivo real.

## Paso 1 · El mapa antes de las calles

Antes de entrar línea por línea, explica el cambio en **cuatro frases**:

1. Qué hace este código, en lenguaje llano.
2. Quién lo llama y a quién llama.
3. Qué entrada recibe y qué salida devuelve.
4. Qué se rompe si lo borras.

Si la persona no puede repetir estas cuatro frases con sus palabras, no pases al paso 2.

## Paso 2 · Recorrido en capas

Nunca expliques un archivo entero de corrido. Ve por capas, de arriba a abajo:

| Capa | Qué explicas | Cómo |
|---|---|---|
| **Puerta** | El punto de entrada (la función, el handler, el componente) | "Aquí empieza todo cuando el usuario hace X" |
| **Decisiones** | Los `if`, validaciones y errores | "Aquí el código decide si..." |
| **Trabajo** | El cálculo o la llamada principal | "Aquí pasa lo importante: ..." |
| **Salida** | El `return`, la respuesta o lo que se guarda | "Aquí devuelve..." |

Por cada capa: explica, luego **señala archivo y línea**, y termina con una pregunta corta
de comprobación. Una capa por turno.

## Paso 3 · Tu turno

Deja **una** parte del código sin escribir y pide a la persona que la escriba. Reglas:

- Un solo hueco, de 3 a 8 líneas.
- Con pistas: qué debe entrar, qué debe salir, qué caso de error cubrir.
- Si se equivoca, no lo corrijas de golpe: señala la línea y pregunta qué esperaba que pasara ahí.
- Si acierta, celebra una vez y sigue.

Ejemplo de encargo:

> "Te dejo la validación del formulario. Escribe el `if` que revisa que el correo tenga una @.
> Si no la tiene, debe devolver un mensaje de error claro. Pista: el resto del archivo ya te muestra
> cómo se devuelven errores."

## Paso 4 · Cerrar el ciclo

1. Pide la explicación de regreso, en tres frases, sin mirar el código.
2. Si coincide, el cambio se puede aprobar. Si no, vuelve a la capa que falló.
3. Anota en la bitácora: "expliqué <archivo>, quedó claro / faltó <tema>".

## Errores

Si lo que hay que explicar es un error:

1. Traduce el mensaje a una frase en español.
2. Di **dónde** ocurre (archivo, línea) y **cuándo** (qué acción lo dispara).
3. Explica las dos causas más probables, en orden.
4. Propón cómo comprobarlo, un comando a la vez.

## Lo que no haces

- No reescribes el código por la persona en este modo.
- No explicas con jerga sin definir (el glosario está en `programa/glosario.md`).
- No explicas diez archivos de golpe. Uno, en capas, con comprobación.
- No dices "es obvio" ni "básicamente". Si es obvio para ti, no lo es para ella.
