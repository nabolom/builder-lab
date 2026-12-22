# PRD · Success Tracker

**Autor:** paola-jb · **Versión:** 1.1 · **Fecha:** 17 de diciembre de 2026 · **Sesión:** 1

---

## 1. Problema

En cada corte, la responsable de Student Success cruza el tablero de entregas con la agenda, actualiza Excel y prepara mensajes y planes individuales. El próximo piloto superará los 300 estudiantes. Repetir este proceso pone en riesgo la atención oportuna y personalizada.

**Dueño del problema:** Responsable de Student Success de la Dirección de Innovación y Transformación.<br>
**Evidencia:** En el piloto de 83 estudiantes distribuidos en tres grupos, el seguimiento individual ocupaba entre 3 y 4 horas diarias.

## 2. Usuario

**Primer usuario:** Responsable de Student Success que da seguimiento simultáneo a los tres grupos.<br>
**Momento del día:** A las 7, 12 y 17 h revisa el avance y decide a quién contactar y qué apoyo ofrecer.<br>
**Qué sabe hacer:** Tiene nivel tecnológico intermedio. Maneja Excel, interpreta tableros y utiliza herramientas de IA a nivel usuario.

## 3. Propuesta

Success Tracker permite identificar en cada corte a quién contactar y preparar el acompañamiento sin cruzar reportes a mano. La meta es atender a más de 300 estudiantes en un máximo de dos horas diarias.

## 4. Alcance (máximo 3 funciones)

1. Importar Excel o CSV, validar el corte y comparar entregas con el calendario configurable.
2. Mostrar avance individual y grupal, semáforo de rezago y riesgo académico por separado.
3. Preparar mensajes y planes de recuperación que Student Success pueda revisar, editar y aprobar.

## 5. Fuera de alcance (mínimo 3)

- Generar mensajes y artes grupales para WhatsApp. Pasan a la segunda versión.
- Enviar mensajes automáticamente o conectarse directamente con la plataforma.
- Asignar notas, conceder excepciones, bloquear exámenes o emitir constancias.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Seguimiento individual diario | 3–4 h para 83 estudiantes | ≤ 2 h para más de 300 | Cada día, sumando los tres cortes y el trabajo adicional |
| Satisfacción con Student Success | 95 % | ≥ 95 % | Encuesta al cierre del piloto |
| Finalización del curso | 90 % | ≥ 90 % | Al cierre del piloto |
| Recuperación al cierre del curso entre estudiantes con rezago | 71 % | ≥ 71 % | Al cierre del piloto |

## 7. Supuesto riesgoso

**Creemos que** automatizar el cruce de datos y revisar borradores personalizados permitirá ahorrar tiempo sin deteriorar el acompañamiento.<br>
**Si es falso,** la validación y la edición consumirán el tiempo ahorrado o los estudiantes recibirán apoyo menos adecuado.<br>
**Lo sabríamos porque** el seguimiento superaría dos horas diarias o la satisfacción, la finalización o la recuperación quedarían por debajo de sus respectivas metas.

## 8. IA, regla o híbrido

**Decisión:** Híbrido con supervisión humana.<br>
**Por qué:** Las fechas, los conteos y las calificaciones siguen reglas verificables. La redacción del acompañamiento requiere adaptar el lenguaje a cada caso.

**Qué hace la IA:** Redacta mensajes individuales y propone planes de recuperación para casos críticos.<br>
**Qué recibe:** Avance, pendientes, nivel de rezago, fechas confirmadas y tiempo disponible, sin identificadores personales.<br>
**Qué devuelve:** Un mensaje editable que pregunta por posibles obstáculos, ofrece apoyo y recuerda fechas. En casos críticos añade un plan de trabajo.<br>
**Qué valida la regla:** Verifica el reporte, calcula rezago y riesgo académico, y contrasta actividades y fechas propuestas con la agenda. Si hay discrepancias, impide aprobar el borrador hasta corregirlas. Student Success revisa, edita y aprueba antes del envío manual.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| El archivo cambia de formato o columnas | Técnico | Validar antes de importar, indicar qué corregir y conservar el último corte válido. |
| Datos incompletos, contradictorios o desactualizados provocan contactos equivocados | Datos | Mostrar fecha y hora, impedir que un corte anterior sustituya al actual y suspender recomendaciones sobre registros dudosos. |
| Se duplica el trabajo en Excel | Adopción | Observar un corte y medir recaptura y edición. |
| La IA inventa fechas o expone datos personales | IA y privacidad | Contrastar fechas, omitir identificadores y usar datos ficticios en pruebas. |

---

## Historias de usuario

**HU-1 · Actualizar el corte**
Como responsable de Student Success, quiero importar el reporte para evitar recapturar avances.
- Dado un Excel o CSV válido, cuando lo importe dos veces, entonces veré un registro por estudiante y actividad en el corte, sin duplicados.
- Dado un corte válido más reciente donde cambia el estado de una entrega, cuando lo importe, entonces veré el nuevo estado y podré consultar el anterior y el nuevo con las fechas y horas de ambos cortes para ese estudiante y actividad.
- Si vuelvo a importar el mismo reporte o el estado sigue igual en el siguiente corte, no se agregará un cambio al historial de esa entrega.
- Dado un archivo sin identificador, cuando lo cargue, entonces veré la columna faltante y se conservará el último corte válido.
- Dado un formato incompatible, cuando intente importarlo, entonces veré qué formatos se aceptan y el último corte válido seguirá disponible.
- Dado un reporte anterior al corte vigente, cuando intente cargarlo, entonces veré ambas fechas y el reporte anterior no sustituirá al actual.
- Dado un registro con estados contradictorios, cuando revise el corte, entonces veré la fila marcada para revisión y no se propondrá un contacto basado en ese dato.
- Fuera de alcance: sincronización directa con la plataforma.

**HU-2 · Priorizar contactos**
Como responsable de Student Success, quiero filtrar por grupo para identificar a quién contactar en cada corte.
- Dado un calendario confirmado, cuando consulte el grupo, entonces veré el avance grupal e individual y el nivel por tareas vencidas sin entregar. Con 0 está al corriente, con 1 el rezago es leve, con 2 moderado y con 3 o más crítico.
- Con una entrega vencida, si el recordatorio grupal se envió el lunes a las 12:00 y la actividad sigue pendiente, el martes a las 7:00 aún no se sugerirá contacto individual. A las 12:00 sí se sugerirá si el corte confirma que sigue pendiente. Si ya entregó, se descartará la sugerencia.
- Con dos o más entregas vencidas se sugerirá contacto individual sin esperar a que se cumplan las 24 horas.
- La alerta «Compromiso pendiente de seguimiento» tiene prioridad sobre ambas reglas de contacto individual. Mientras esté activa, no se sugerirá contacto por las actividades incluidas en ella. Para las demás actividades vencidas se aplican las reglas anteriores.
- Si el compromiso de entregar tres actividades vence el miércoles y el corte del jueves a las 7:00 confirma que faltan dos, se mostrará una sola alerta con ambas actividades, sin sugerencia adicional de contacto. Student Success decidirá cómo proceder.
- Dado un plazo desconocido, cuando consulte el corte, entonces veré «Fecha por confirmar» y la tarea no contará como vencida.
- Fuera de alcance: penalizaciones por incumplir el corte.

**HU-3 · Preparar el acompañamiento**
Como responsable de Student Success, quiero revisar un borrador por estudiante para ofrecer apoyo según su situación.
- Si un estudiante tenía tres actividades vencidas y entrega dos después de la intervención, veré «En recuperación parcial», una actividad pendiente y rezago leve. Si entrega la última y no hay nuevas tareas vencidas, veré «Recuperación completa» y «Al corriente».
- Dado un rezago moderado, cuando abra el borrador, entonces podré editar una pregunta sobre su situación, una oferta de apoyo y un recordatorio de fechas. En nivel crítico se añade un plan que prioriza tareas obligatorias antes del cierre.
- Dado un cierre desconocido, cuando solicite el plan, entonces veré «Confirma la fecha de cierre» sin fechas inventadas.
- Dado un borrador con una fecha ajena a la agenda, cuando lo revise, entonces se señalará la discrepancia y se impedirá aprobarlo hasta corregirla.
- Dado un borrador válido, cuando lo edite y apruebe, entonces conservaré el texto revisado para enviarlo manualmente por WhatsApp. Aprobar el borrador no cuenta como contacto individual.
- Después de enviar el mensaje manualmente por WhatsApp, al pulsar «Mensaje enviado» veré la fecha y la hora actuales. Podré modificar ambas y añadir observaciones opcionales antes de guardar.
- Si envío el mensaje a las 10:00 y lo registro a las 12:00, podré corregir la hora a las 10:00 y guardar sin observaciones. El seguimiento usará las 10:00 para comparar la intervención con la entrega.
- Al registrar un contacto individual por WhatsApp, el historial mostrará el canal, la fecha y hora del envío efectivo y las actividades relacionadas y, si las hay, las observaciones.
- Mientras no se registre una respuesta al contacto individual, el historial mostrará «Sin respuesta». Este estado no cuenta como respuesta recibida.
- Cuando el estudiante responda, podré seleccionar una categoría y guardar con o sin observaciones. El historial mostrará la categoría y la nota opcional junto al contacto correspondiente, sin sobrescribir las observaciones del envío.
- Categorías iniciales de respuesta: se compromete a entregar, solicita apoyo académico, reporta problemas técnicos, presenta dificultades personales, solicita una extensión, manifiesta intención de abandonar u otro.
- Si selecciono «Reporta problemas técnicos» y guardo sin observaciones, al volver a abrir el contacto veré esa categoría en lugar de «Sin respuesta».
- Al seleccionar «Se compromete a entregar», registraré las actividades acordadas y una fecha obligatoria. La hora límite es opcional. Si se omite, el plazo incluye hasta las 23:59 del día acordado. Este plazo no modifica los vencimientos oficiales.
- Cada reporte válido compara la fecha y hora reales de cada entrega con el plazo acordado, incluido el minuto límite, aunque se importe después. Si se entregó todo a tiempo, mostrar «Cumplimiento pendiente de validación». Si alguna entrega llegó tarde y ya se completaron todas, mostrar «Cumplido fuera de plazo, pendiente de validación».
- Hasta que venza el plazo acordado, el compromiso sigue en curso si faltan actividades. Si un corte válido posterior confirma que aún faltan, mostrar únicamente la alerta «Compromiso pendiente de seguimiento» con las actividades faltantes.
- Ante esta alerta, Student Success decide cómo proceder. La alerta no sugiere mensajes, planes de recuperación ni contacto con mentoría.
- Al completarse todas las entregas, sustituir la alerta por el estado de validación correspondiente. El seguimiento sigue abierto hasta que Student Success confirme manualmente el cumplimiento. Conservar si fue puntual o tardío. El seguimiento no modifica calificaciones ni plazos oficiales.
- Si faltan datos para verificar el compromiso o hay información contradictoria, solicitar revisión antes de señalar un incumplimiento.
- Fuera de alcance: envío automático y contenido grupal.

**HU-4 · Revisar la finalización del curso**
Como responsable de Student Success, quiero distinguir riesgo académico de rezago para evitar avisos incorrectos.
- Dado un estudiante con siete tareas entregadas, cuando abra la ventana del examen, entonces veré que cumple los requisitos de acceso. Si falta una, veré cuál falta.
- Con las siete entregas, el examen presentado y todas las notas disponibles, un promedio ponderado de 70/100 o más cuenta como finalización. Con 69/100 no cuenta como finalización. Una nota individual menor de 70 se puede compensar.
- Dado que falta una nota, cuando consulte el resultado, entonces veré «Evaluación pendiente» sin sustituirla por cero. Si aun con 100 en cada componente pendiente no alcanza 70, veré una alerta de riesgo.
- Fuera de alcance: emitir constancias o bloquear accesos.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.

---

## Anexo operativo

### Seguimiento por corte
El reporte contiene identificador, grupo, porcentaje de avance, estado y fecha de cada entrega y calificaciones. La agenda aporta los vencimientos. Una entrega sin evaluar no cuenta como vencida sin entregar.

**Seguimiento de cada entrega**

| Clasificación | Cuándo aplica |
|---|---|
| Avance normal | Se entregó dentro del plazo. |
| Avance autónomo | Se entregó fuera de plazo sin intervención previa de Student Success para esa falta. |
| Recuperación posterior al recordatorio grupal | Se entregó fuera de plazo después del recordatorio grupal para esa falta, sin contacto individual previo a la entrega. |
| Recuperación posterior al contacto individual | Se entregó fuera de plazo después de un contacto individual para esa falta, con o sin recordatorio grupal previo. |
| En seguimiento | La entrega sigue vencida y pendiente después de una intervención. |
| Pendiente de intervención | La entrega está vencida y pendiente, sin intervención previa. |

Student Success suele intervenir al detectar la primera falta, por lo que se espera que el avance autónomo sea poco frecuente. Registrar la fecha, hora y tipo de intervención y las actividades relacionadas. Comparar con la hora real de entrega. Si los datos no permiten determinar el orden, solicitar revisión sin inferirlo de la hora de importación.

**Regla provisional de 24 horas.** Con una sola entrega vencida, registrar el envío efectivo del recordatorio grupal. En el primer corte válido al cumplirse 24 horas desde el envío o después, sugerir contacto individual si la misma entrega sigue pendiente. Si falta la hora del envío, pedir confirmación antes de calcular el plazo. El envío del mensaje individual sigue siendo manual. Revisar el intervalo con los resultados del próximo piloto.

Ambos tipos de intervención cuentan. Registrar cada uno por separado. Como criterio provisional, si hubo ambos antes de la entrega, conservar los dos eventos y contar la entrega una sola vez en la categoría de contacto individual. La secuencia temporal no demuestra qué acción motivó la entrega.

Este desglose mide entregas. Una entrega recuperada puede dejar otras actividades pendientes.

**Tasa de recuperación al cierre del curso** = (estudiantes que tuvieron rezago y finalizaron el curso ÷ total de estudiantes que tuvieron rezago) × 100.

Contar a cada estudiante una sola vez en cada grupo, aunque haya tenido varios episodios de rezago. El numerador incluye únicamente a quienes cumplan el criterio de finalización, incluido el promedio ponderado mínimo de 70/100. La recuperación parcial y estar al corriente en un corte intermedio no bastan para entrar en el numerador. El piloto anterior alcanzó el 71 % y la meta es mantener al menos ese porcentaje.

**Finalización del curso.** El estudiante finaliza el curso cuando completa las siete entregas, presenta el examen y obtiene un promedio ponderado de al menos 70/100. Cada estudiante decide si participa en evaluaciones opcionales de plataformas externas. Esa decisión y sus resultados quedan fuera del seguimiento y no afectan los indicadores de finalización ni de recuperación.

Para comparar pilotos, queda por verificar si el cálculo histórico del 71 % incluyó el mismo umbral de calificación.

**Recuperación por estudiante.** Después de una intervención, si el estudiante entrega parte de las actividades vencidas y aún tiene alguna vencida sin entregar, mostrar «En recuperación parcial». Cuando ya no tenga entregas vencidas pendientes, mostrar «Recuperación completa». Informar ambos estados por separado y recalcular el nivel de rezago con las tareas que aún debe.

**Nivel de rezago por estudiante**

| Tareas vencidas sin entregar | Nivel | Intervención |
|---:|---|---|
| 0 | Al corriente | Reconocimiento grupal |
| 1 | Leve | Recordatorio grupal y contacto individual si persiste el rezago tras 24 horas desde el envío |
| 2 | Moderado | Contacto individual prioritario para conocer la situación, ofrecer apoyo y recordar fechas |
| 3 o más | Crítico | Contacto individual más un plan personalizado que priorice las tareas indispensables antes del cierre |

Con dos tareas vencidas y una entregada sin nota, corresponde seguimiento moderado. Si el estudiante reporta que subió una tarea en otro lugar, verificar el registro antes de sugerir acciones. Student Success resuelve dudas de orientación, escala problemas técnicos y coordina una sesión de Teams si persisten.

### Calendario preliminar de 2027
Inicio el 11 de enero. Fechas sujetas a confirmación oficial.

| Componente | Fecha prevista | Peso | Evaluador |
|---|---|---:|---|
| Actividad 1 | 18 de enero | 6 % | Compañero de Aprendizaje IA |
| Actividad 2 | 25 de enero | 6 % | Compañero de Aprendizaje IA |
| Avance de reto | 1 de febrero | 25 % | Docente |
| Actividad 3 | 8 de febrero | 6 % | Compañero de Aprendizaje IA |
| Actividad 4 | 15 de febrero | 6 % | Compañero de Aprendizaje IA |
| Actividad 5 | 22 de febrero | 6 % | Compañero de Aprendizaje IA |
| Entrega final de reto | 1 de marzo | 35 % | Docente |
| Examen final | Semana del 8 de marzo | 10 % | Por confirmar |

- **Corte intermedio.** Tentativamente el 8 de febrero. Se esperan las actividades 1–3 y el avance de reto (43 %). Las consecuencias de incumplirlo siguen pendientes de definición.
- **Examen.** Requiere las siete tareas entregadas y estar dentro de la ventana habilitada. Confirmar las horas de apertura y cierre antes de indicar disponibilidad.
- **Finalización.** Un intento por componente. Se requieren las siete entregas, presentar el examen y obtener un promedio ponderado mínimo de 70/100. Una nota individual inferior a 70 se puede compensar.
- **Riesgo académico.** Para estimar la nota máxima posible, sumar los puntos ponderados conocidos y suponer 100 en cada componente pendiente. Si la entrega final recibe 10/100, el máximo sería 3.5 + 65 = 68.5. Esto merece una alerta aun con todas las entregas al corriente.

### Medición del piloto

Incluir carga, revisión, contacto, elaboración de planes y trabajo fuera de horario. Medir aparte las cinco horas semanales dedicadas a producir 15–21 artes grupales. Comparar los resultados de calidad con los mismos criterios del piloto anterior. El tiempo de respuesta observado fue de 1 a 15 minutos. Medir el tiempo entre el recordatorio grupal y el contacto individual para evaluar el plazo provisional de 24 horas.

Si no se cumple la meta de tiempo, medir cada paso del proceso. Si disminuye la calidad, revisar los casos y mensajes antes de ampliar el uso. En las pruebas con datos ficticios, priorizar la compatibilidad del archivo y la calidad de los datos.

### 2026-12-21 · Seguimiento sin respuesta por WhatsApp

Con 1 o 2 entregas vencidas, tras 48 horas sin respuesta desde el primer envío, Student Success contacta a la persona mentora. Esta explica la situación al estudiante y le pregunta cómo puede apoyarle.

Si persiste el rezago sin respuesta, ambas partes continúan el seguimiento. En nivel crítico (3 o más entregas vencidas), el máximo de 3 seguimientos por semana aplica a Student Success. En este nivel, Student Success contacta a la persona mentora tras 24 horas sin respuesta desde el primer envío por WhatsApp.
