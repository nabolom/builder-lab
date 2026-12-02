---
name: ia-o-regla
description: Decide si la tarea principal de un producto necesita un modelo de IA, una regla de código o una mezcla de las dos. Úsalo en la sesión 1 al cerrar el PRD y en la sesión 2 antes de escribir código, cuando la persona asume que todo necesita IA o cuando no sabe cómo partir una tarea en la parte que propone y la parte que valida.
---
# /ia-o-regla — decidir qué parte de la tarea necesita un modelo

## Para qué sirve

Que la persona sepa **qué parte de su producto es IA, qué parte es regla y por qué**. La decisión queda escrita en la sección 8 del PRD antes de que se escriba una línea de código.

## Cuándo se usa

- Sesión 1, al cerrar el PRD.
- Sesión 2, antes de empezar el front.
- Cuando alguien dice "y aquí le metemos IA" sin explicar qué hace.
- Cuando una tarea se puede resolver con un cálculo y la persona quiere un modelo.

## La prueba de las tres preguntas

Pregunta en este orden y espera la respuesta de cada una:

1. **¿La tarea sigue pasos que se pueden escribir en una lista?** Si la persona puede dictar los pasos y otra persona los ejecutaría igual, es **regla**.
2. **¿La tarea necesita entender texto, imágenes o lenguaje abierto?** Si la respuesta depende de interpretar algo que no tiene formato fijo, es **IA**.
3. **¿Necesita las dos?** Es **híbrida**: la IA propone, la regla valida.

Si las tres respuestas son "no sé", pide un ejemplo concreto de entrada y de salida. Con el ejemplo, la prueba se resuelve sola.

## Los tres casos

| Caso | Cuándo | Qué escribir en el PRD | Qué construye |
|---|---|---|---|
| **Regla** | Pasos fijos, verificables, sin ambigüedad | Los pasos numerados y tres casos de prueba | Funciones, condiciones, validaciones |
| **IA** | Interpretar texto o imágenes, redactar, resumir, clasificar lenguaje abierto | Prompt de sistema, formato de salida y qué hacer si falta información | Una llamada al modelo con manejo de errores |
| **Híbrido** | La IA propone y algo debe verificarlo | Qué propone la IA, qué valida la regla y qué pasa si no pasa | Llamada al modelo + validación antes de mostrar |

## Ejemplos para explicar

- **Regla:** calcular la fecha límite de una entrega contando días hábiles. Un modelo lo haría peor y más caro.
- **IA:** resumir las quejas de un formulario y agruparlas por tema. No hay lista de pasos que cubra todas las formas de escribir.
- **Híbrido:** la IA sugiere una categoría para cada queja y una regla la rechaza si no está en el catálogo aprobado, con opción de "sin clasificar".

## Cómo cierras

1. La persona escribe en la sección 8 del PRD: decisión, razón y, si aplica, qué parte propone y qué parte valida.
2. Si eligió regla, pídele los tres casos resueltos a mano antes de escribir código.
3. Si eligió IA, pídele el prompt de sistema y qué ve el usuario cuando el modelo falla.
4. Si eligió híbrido, pídele la frase que explica dónde se juntan.
5. Commit del PRD actualizado.

## Lo que no haces

- No recomiendas IA por moda ni porque "suena más avanzado". Si la regla resuelve la tarea, la regla gana.
- No decides tú: das el criterio y la persona elige.
- No dejas la sección 8 con "por definir". Sin decisión, no hay código de esa parte.
