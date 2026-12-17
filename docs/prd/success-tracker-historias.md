# Success Tracker · Historias de usuario
[PRD 1.0](success-tracker.md) · Pruebas con datos ficticios

**HU-1 · Actualizar el corte**
Como responsable de Student Success, quiero importar el reporte para evitar recapturar avances.
Criterios de aceptación:
- Dado un Excel o CSV válido, cuando lo importe dos veces, entonces veré un registro por estudiante y actividad en el corte, sin duplicados.
- Dado un archivo sin identificador, cuando lo cargue, entonces veré la columna faltante y se conservará el último corte válido.
Fuera de alcance de esta historia: sincronización directa con la plataforma.

**HU-2 · Priorizar contactos**
Como responsable de Student Success, quiero filtrar por grupo para identificar a quién contactar en cada corte.
Criterios de aceptación:
- Dado un calendario confirmado, cuando consulte el grupo, entonces veré el avance grupal e individual y el nivel por tareas vencidas sin entregar. Con 0 está al corriente, con 1 el rezago es leve, con 2 moderado y con 3 o más crítico. Solo los últimos dos requieren contacto individual.
- Dado un plazo desconocido, cuando consulte el corte, entonces veré «Fecha por confirmar» y la tarea no contará como vencida.
Fuera de alcance de esta historia: penalizaciones por incumplir el corte.

**HU-3 · Preparar el acompañamiento**
Como responsable de Student Success, quiero revisar un borrador por estudiante para ofrecer apoyo según su situación.
Criterios de aceptación:
- Dado un rezago moderado, cuando abra el borrador, entonces podré editar una pregunta sobre su situación, una oferta de apoyo y un recordatorio de fechas. En nivel crítico se añade un plan que prioriza tareas obligatorias antes del cierre.
- Dado un cierre desconocido, cuando solicite el plan, entonces veré «Confirma la fecha de cierre» sin fechas inventadas.
Fuera de alcance de esta historia: envío automático y contenido grupal.

**HU-4 · Revisar la certificación**
Como responsable de Student Success, quiero distinguir riesgo académico de rezago para evitar avisos incorrectos.
Criterios de aceptación:
- Dado un estudiante con siete tareas entregadas, cuando abra la ventana del examen, entonces veré que cumple los requisitos de acceso. Si falta una, veré cuál falta.
- Dado un expediente completo, cuando calcule el promedio, entonces 70 cumple y 69 no cumple. Una nota individual menor de 70 no descalifica por sí sola.
- Dado que falta una nota, cuando consulte el resultado, entonces veré «Evaluación pendiente» sin sustituirla por cero. Si aun con 100 en cada componente pendiente no alcanza 70, veré una alerta de riesgo.
Fuera de alcance de esta historia: emitir certificados o bloquear accesos.

## Primer encargo al agente (modo plan)
> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
