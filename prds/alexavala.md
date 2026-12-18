# PRD · Filtro de atribución de leads

**Autor:** Alex Zavala · **Versión:** 1.0 · **Fecha:** 2026-12-11 · **Sesión:** 1

---

## 1. Problema

El equipo de Growth pierde atribución confiable de leads porque el origen de canal en el CRM no distingue el canal en varios flujos, y cada canal/herramienta mide distinto. Esto ocurre cada vez que un lead entra por alguno de los 6 canales (marketing digital, prospección digital, socios comerciales, referidos, continuidad y un canal nuevo — pendiente por confirmar). Hoy se resuelve con mecanismos distintos por canal; el deck no documenta uno común. Eso le cuesta [Supuesto: horas de reconciliación manual y decisiones de inversión de pauta mal informadas] — costo real en horas o dinero: pendiente por confirmar.

**Dueño del problema:** Líder de Growth (área Growth / Marketing).
**Evidencia:** deck ejecutivo interno de campañas (noviembre 2026) + instrucción verbal del líder de área. Sin auditoría de datos propia todavía — no hay caso concreto comprobado, es un riesgo marcado en la hipótesis.

## 2. Usuario

**Primer usuario:** Líder de Growth.
**Momento del día:** al revisar reportes de canal antes de reuniones de inversión en pauta, o al calcular pagos a socios comerciales y referidores.
**Qué sabe hacer:** nivel (b) con la terminal; usa el CRM y la herramienta de BI del equipo como usuario de negocio, no programa.

## 3. Propuesta

El filtro valida y asigna el origen correcto de cada lead antes de que llegue al CRM, sin que el equipo tenga que reconciliar manualmente entre el CRM y la herramienta de BI.

## 4. Alcance (máximo 3 funciones)

1. Cruzar el ID de cada lead contra los canales conocidos y marcar cuando el origen esté vacío o sea contradictorio entre fuentes.
2. Aplicar una regla de prioridad de atribución (a definir con el líder) cuando dos fuentes den canales distintos para el mismo lead.
3. Generar un reporte de leads con atribución dudosa o vacía, por canal, para medir el tamaño real del problema.

## 5. Fuera de alcance

- No conecta ni resuelve el registro del canal nuevo en el sistema donde se registra hoy — ese canal sigue pendiente por confirmar con el líder.
- No cambia cómo la herramienta de BI o el equipo cuentan por periodo (año natural vs. ciclo) — eso es un problema de reportes, no de atribución, y no lo toca este filtro.
- No calcula ni paga comisiones a socios comerciales ni referidores — solo deja la atribución correcta disponible para quien sí lo haga.
- No sustituye la iniciativa interna de calidad de datos de canal que ya existe en el equipo; esa sigue siendo la responsable de la política de canal.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| % de leads con origen vacío o contradictorio | por medir (pendiente auditoría) | debajo del umbral que fije el líder (5% provisional, por confirmar) | fecha por definir con el líder |

## 7. Supuesto riesgoso

**Creemos que** el problema de atribución duele lo suficiente para justificar el producto.
**Si es falso,** el filtro resuelve algo que no tiene impacto real en horas, dinero o decisiones de inversión.
**Lo sabríamos porque** en una muestra de registros del último mes que incluya al menos 3 canales, el % con origen vacío o contradictorio queda debajo del umbral que fije el líder (5% provisional); o porque el error se concentra en un solo canal y se resuelve con una regla de etiquetado, sin necesidad de un filtro.

## 8. IA, regla o híbrido

**Decisión:** Regla.
**Por qué:** cruzar IDs y aplicar una regla de prioridad de atribución es un procedimiento fijo y verificable — no requiere interpretar lenguaje abierto ni ambigüedad semántica.

**Pasos:**
1. Tomar el ID del lead reportado por cada fuente (CRM, herramienta de BI, canal de origen).
2. Comparar el canal reportado por cada fuente para ese ID.
3. Si todas las fuentes coinciden, asignar ese canal.
4. Si no coinciden o falta el dato, aplicar la regla de prioridad [a definir con el líder] o marcar como "atribución dudosa" para revisión manual.
5. Enviar al CRM solo con el campo de atribución ya resuelto.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| No hay evidencia propia de que el problema ocurra con frecuencia o costo real; se podría construir para un problema pequeño | datos | Auditar una muestra real (≥3 canales, último mes) antes de construir el filtro completo |
| El producto podría duplicar una iniciativa interna de calidad de datos de canal que ya existe en el equipo | adopción | Alinear con el líder qué cubre cada uno antes de construir; esa iniciativa hoy no mide ni tiene línea base, el filtro sí lo haría |
| Acceso pendiente al CRM y a la herramienta de BI — sin acceso no se puede auditar ni validar | técnico | Solicitar acceso como primer paso, antes de la auditoría |
| El canal nuevo no está confirmado ni mapeado en la herramienta de BI | datos | Confirmar con el líder antes de incluirlo en el alcance |

---

## Historias de usuario

**HU-1 · Detectar leads con atribución contradictoria o vacía**
Como Líder de Growth, quiero que el sistema marque los leads cuyo canal de origen es contradictorio o está vacío, para poder revisarlos antes de que lleguen al CRM con un dato equivocado.
- Dado un lead con el mismo ID reportado por dos fuentes con canales distintos, cuando el filtro lo procesa, entonces el lead queda marcado como "atribución dudosa".
- Dado un lead sin ningún canal de origen, cuando el filtro lo procesa, entonces el lead queda marcado como "origen vacío".
- Fuera de alcance de esta historia: resolver automáticamente cuál es el canal correcto.

**HU-2 · Reporte de leads con atribución dudosa o vacía**
Como Líder de Growth, quiero un reporte con los leads marcados como dudosos o vacíos por canal, para medir qué tan grande es el problema antes de invertir más en el filtro.
- Dado un conjunto de leads procesados en un periodo, cuando genero el reporte, entonces veo el % de leads dudosos o vacíos por canal.
- Dado que no hay leads procesados en el periodo, cuando genero el reporte, entonces el reporte indica "sin datos para este periodo", no un error.
- Fuera de alcance de esta historia: comparar el resultado contra la iniciativa interna de calidad de datos de canal.

**HU-3 · Aplicar una regla de prioridad de atribución**
Como Líder de Growth, quiero que el sistema asigne un canal único usando una regla de prioridad acordada, para no decidir caso por caso cuando hay más de una fuente.
- Dado un lead con atribución dudosa y una regla de prioridad definida, cuando el filtro la aplica, entonces el lead queda con un solo canal asignado y una nota de "resuelto por regla".
- Dado un lead que no cumple ninguna condición de la regla, cuando el filtro lo procesa, entonces el lead queda marcado para revisión manual, no se le asigna un canal al azar.
- Fuera de alcance de esta historia: definir cuál es la regla de prioridad (eso lo decide el líder).

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
