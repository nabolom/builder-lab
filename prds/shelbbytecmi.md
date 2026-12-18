# PRD · Tablero de iniciativas

**Autor:** shelbbytecmi · **Versión:** 1.0 · **Fecha:** 2026-12-03 · **Sesión:** 1

---

## 1. Problema

La líder de iniciativas estratégicas pierde ≈1 h por reunión (≈9 veces al mes) copiando la misma decisión a 5 lugares (PDF, SharePoint, mensajes, correos y aviso a su líder), y aun así en las juntas de seguimiento (3 por semana) se pierden ≈15 min re-explicando lo ya decidido, porque el avance de 14 iniciativas activas vive en PDFs con muchas versiones y sin trazabilidad. Hoy lo resuelve con transcripción → Claude → PDF; el Planner que existía se abandonó. Eso cuesta ≈2 h/semana de copiado + ≈4.5 h de equipo/semana en juntas, e iniciativas que no avanzan por falta de tiempo en las juntas.

**Dueño del problema:** Líder de iniciativas estratégicas, Atracción B2C.
**Evidencia:** caso real del 2026-12-03: ciclo completo ≈60 min (20 min PDF + 40 min SharePoint, mensajes y aviso). En la última junta se preguntaron cosas ya decididas en el PDF (≈15 min, 6+ personas). Planner abandonado "por tedioso y porque la info real vivía en el PDF".

## 2. Usuario

**Primer usuario:** Líder de iniciativas estratégicas (registra y edita).
**Momento del día:** justo después de cada reunión donde se toma una decisión, o cuando su líder le avisa una decisión por mensaje.
**Qué sabe hacer:** usa Claude, Excel, SharePoint y Planner a diario; no programa.

**Usuarios que consultan (solo lectura):** 5 líderes de canal, antes de cada junta; los líderes de los líderes, cuando quieren ver el avance consolidado sin pedir un reporte.

## 3. Propuesta

Tablero de iniciativas permite registrar las decisiones de cada reunión y visualizarlas en un solo lugar en menos de 20 minutos, sin copiar la misma decisión a 5 lugares ni volver a explicarla en la junta.

## 4. Alcance (máximo 3 funciones)

1. **Lista de iniciativas + vista consolidada.** 6 campos: nombre, responsable, canal a impactar, estatus, hipótesis, última decisión. El backlog es un valor de estatus. Vista de solo lectura para los líderes de los líderes con resumen por estatus y por canal.
2. **Registrar una decisión.** A partir de una transcripción o de un mensaje; cada registro se suma al historial de la iniciativa y actualiza su "última decisión".
3. **Detalle de una iniciativa con su historial.** Todo el trabajo realizado, con fecha, para que se vea la trazabilidad.

## 5. Fuera de alcance (de esta versión)

- No vamos a hacer actividades por hacer estilo Planner (mover, agregar y quitar tareas). Primer candidato a versión 2 si la herramienta se mantiene al día.
- No vamos a hacer avisos automáticos a involucrados ni a la líder.
- No vamos a exportar a PDF: el tablero es la única fuente de verdad.
- No vamos a dar permisos de edición por líder: solo la líder de iniciativas estratégicas edita; los demás consultan.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Preguntas sobre cosas ya decididas, por junta de seguimiento | Por medir (conteo desde la semana del 2026-12-07) | 0 | 4 semanas después de empezar a usarlo |
| Tiempo por ciclo de registro después de una reunión | ≈60 min | ≤20 min | 4 semanas después de empezar a usarlo |
| Días sin actualizar después de una reunión | Por medir | ≤7 | Cada semana de uso |

## 7. Supuesto riesgoso

**Creemos que** la líder la usará y la mantendrá al día, y que los líderes la consultarán antes de las juntas.
**Si es falso,** pasa lo mismo que con el Planner: queda otra herramienta desactualizada y el PDF vuelve.
**Lo sabríamos porque** después de 4 semanas de uso, en más de la mitad de las juntas se sigue preguntando algo ya decidido, o la herramienta pasa más de 1 semana sin actualizarse después de una reunión.

## 8. IA, regla o híbrido

**Decisión:** híbrido (tentativo; confirmar con `/ia-o-regla` en la sesión 2).
**Por qué:** la decisión llega como texto libre y desordenado (transcripción o mensaje); entender a qué iniciativa se refiere y resumirla no se puede escribir como pasos. Guardar, filtrar y validar sí.

**Qué hace la IA:** extraer y resumir: propone a qué iniciativa aplica y la decisión en una línea.
**Qué recibe:** el texto de una transcripción o de un mensaje (datos de prueba en el repositorio).
**Qué devuelve:** iniciativa sugerida + decisión resumida.
**Qué valida la regla:** que la iniciativa exista en la lista y que el estatus sea uno de los permitidos. La líder confirma antes de guardar.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| No sé programar | técnico | Construir por partes, plan primero y código después; 3 funciones; la IA al final (sesión 4) |
| Información confidencial en transcripciones y decisiones | datos | Solo datos de prueba en el repositorio; las transcripciones reales nunca se versionan; confirmar con TI qué está permitido antes de pasar información real a un modelo |
| Que no lo usen (antecedente: Planner) | adopción | Criterio de muerte medido cada semana; solo una persona edita; registrar en ≤20 min |
| Decisiones que llegan por mensaje de la líder | adopción | El registro acepta cualquier texto: transcripción o mensaje |

---

## Historias de usuario

Ordenadas por riesgo: primero lo que pone a prueba el supuesto (que actualizar sea fácil).

**HU-1 · Registrar una decisión**
Como líder de iniciativas estratégicas, quiero registrar la decisión de una reunión en una iniciativa para no copiarla a 5 lugares.
- Dado que existe la iniciativa, cuando elijo la iniciativa, escribo la decisión y guardo, entonces aparece arriba en su historial con la fecha de hoy y se actualiza su "última decisión".
- Dado que la decisión está vacía o no elegí iniciativa, cuando intento guardar, entonces veo "Elige una iniciativa y escribe la decisión" y no se guarda nada.
- Fuera de alcance: que la IA lea la transcripción (HU-5).

**HU-2 · Ver la lista de iniciativas**
Como líder de canal, quiero ver todas las iniciativas con su estatus y última decisión para llegar a la junta sabiendo lo ya decidido.
- Dado que hay iniciativas, cuando abro el tablero, entonces veo nombre, responsable, canal, estatus y última decisión, y puedo filtrar por estatus (activa, backlog, pausada, cerrada).
- Dado que no hay iniciativas, cuando abro el tablero, entonces veo "Todavía no hay iniciativas registradas" en lugar de una tabla vacía.
- Fuera de alcance: editar desde la cuenta de un líder de canal.

**HU-3 · Ver el historial de una iniciativa**
Como líder de los líderes, quiero ver todo lo que se ha decidido en una iniciativa, con fecha, para entender el trabajo realizado sin pedir un reporte.
- Dado que la iniciativa tiene registros, cuando la abro, entonces veo sus 6 campos y su historial del más reciente al más antiguo.
- Dado que la iniciativa no tiene registros, cuando la abro, entonces veo "Aún no hay decisiones registradas".
- Fuera de alcance: editar o borrar registros del historial.

**HU-4 · Vista consolidada**
Como líder de los líderes, quiero un resumen de todas las iniciativas por estatus y por canal para ver de un vistazo en qué está el área.
- Dado que hay iniciativas, cuando abro la vista consolidada, entonces veo el conteo por estatus (ej. 14 activas · 60 en backlog) y la lista agrupada por canal.
- Dado que entro a la vista consolidada, cuando busco cómo editar, entonces no hay botones de edición: es solo lectura.
- Fuera de alcance: gráficas de tendencia y exportar.

**HU-5 · La IA propone desde una transcripción o un mensaje** (sesión 4)
Como líder de iniciativas estratégicas, quiero pegar una transcripción o un mensaje y que se me proponga la iniciativa y la decisión resumida para registrar en menos de 20 minutos.
- Dado un texto de prueba que menciona una iniciativa existente, cuando pido la propuesta, entonces veo la iniciativa sugerida y la decisión en una línea, y puedo corregirlas antes de guardar.
- Dado que la IA sugiere una iniciativa que no existe en la lista, cuando llega la propuesta, entonces la regla la rechaza y veo "No encontré la iniciativa, elígela tú".
- Fuera de alcance: leer transcripciones directo de Teams o SharePoint.

---

## Primer encargo al agente (modo plan) · para la sesión 2

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
