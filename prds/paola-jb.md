# PRD · Success Tracker

**Autor:** paola-jb · **Versión:** 1.1 · **Fecha:** 17 de diciembre de 2026 · **Sesión:** 1

---

## 1. Problema

En cada corte, la responsable de Student Success cruza el tablero de entregas con la agenda, actualiza Excel y prepara mensajes y planes individuales. El próximo piloto superará los 300 estudiantes. Repetir este proceso pone en riesgo la atención oportuna y personalizada.

**Dueño del problema:** Responsable de Student Success de la Dirección de Innovación y Transformación.<br>
**Evidencia:** En el piloto de 83 estudiantes distribuidos en tres grupos, se reportaron entre 3 y 4 horas diarias de seguimiento individual. Actualmente se registran las interacciones realizadas sin medir su duración. El conteo por sí solo no permite verificar la meta de dos horas diarias en promedio.

## 2. Usuario

**Primer usuario:** Responsable de Student Success que da seguimiento simultáneo a los tres grupos.<br>
**Momento del día:** A las 7, 12 y 17 h revisa el avance y decide a quién contactar y qué apoyo ofrecer.<br>
**Qué sabe hacer:** Tiene nivel tecnológico intermedio. Maneja Excel, interpreta tableros y utiliza herramientas de IA a nivel usuario.

## 3. Propuesta

Success Tracker permite identificar en cada corte a quién contactar y preparar el acompañamiento sin cruzar reportes a mano. La meta es atender a más de 300 estudiantes con un promedio diario de hasta dos horas durante el piloto.

## 4. Alcance (máximo 3 funciones)

1. Importar Excel o CSV, validar el corte y comparar entregas con el calendario configurable.
2. Mostrar avance individual y grupal, semáforo de rezago y, solo en Desempeño académico, el indicador de riesgo académico. Incluir en el tablero un cronómetro de seguimiento diario.
3. Preparar mensajes y planes de recuperación que Student Success pueda revisar, editar y aprobar.

## 5. Fuera de alcance (mínimo 3)

- Generar mensajes y artes grupales para WhatsApp. Pasan a la segunda versión.
- Enviar mensajes automáticamente o conectarse directamente con la plataforma.
- Asignar notas, conceder excepciones, bloquear exámenes o emitir constancias.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Tiempo diario promedio de seguimiento individual | 3–4 h para 83 estudiantes | ≤ 2 h para más de 300 | Al cierre del piloto, incluidos los tres cortes y el trabajo adicional |
| Satisfacción con Student Success | Menciones positivas en entrevistas, sin medición cuantitativa | ≥ 90 % | Encuesta de cierre del piloto |
| Finalización del certificado (ambos resultados) | 90 % | ≥ 90 % | Al cierre del piloto |
| Recuperación al cierre del curso entre estudiantes con rezago | 71 % | ≥ 71 % | Al cierre del piloto |

## 7. Supuesto riesgoso

**Creemos que** automatizar el cruce de datos y revisar borradores personalizados permitirá ahorrar tiempo sin deteriorar el acompañamiento.<br>
**Si es falso,** la validación y la edición consumirán el tiempo ahorrado o los estudiantes recibirán apoyo menos adecuado.<br>
**Lo sabríamos porque** el promedio diario de seguimiento del piloto superaría dos horas o la finalización o la recuperación quedarían por debajo de sus metas. También se incumple la meta si la satisfacción al cierre es inferior al 90 %.

## 8. IA, regla o híbrido

**Decisión:** Híbrido con supervisión humana.<br>
**Por qué:** Las fechas, los conteos y las calificaciones siguen reglas verificables. La redacción del acompañamiento requiere adaptar el lenguaje a cada caso.

**Qué hace la IA:** Redacta mensajes individuales y propone planes de recuperación para casos críticos.<br>
**Qué recibe:** Avance, pendientes, nivel de rezago, fechas confirmadas, tiempo disponible y un resumen de las interacciones anteriores y los compromisos de recuperación, sin identificadores personales.<br>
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

**Tablero principal · Último corte válido**

1. **Estado del grupo.** Mostrar primero cuántos estudiantes están al corriente y cuántos tienen rezago. Contar a cada persona una sola vez.
2. **Actividades vencidas.** Mostrar debajo cada actividad con plazo vencido confirmado y el número de estudiantes que aún no la han entregado. Excluir las fechas por confirmar.

Ambos bloques usan el mismo grupo y corte. Si en un grupo de 30 una sola persona tiene dos actividades vencidas sin entregar y las demás están al corriente, el resumen muestra 29 al corriente y 1 con rezago. Cada una de esas dos actividades muestra 1 estudiante pendiente.

Al seleccionar una actividad vencida, Student Success verá en la misma vista únicamente a quienes aún no la hayan entregado, con su nivel de rezago general y su último seguimiento. Podrá preparar un mensaje desde una fila o seleccionar a varios estudiantes y preparar borradores en lote. En ambos casos se aplicarán las reglas de contacto a cada estudiante. Student Success podrá revisar, editar y aprobar cada borrador personalizado por separado en la misma vista. El envío por WhatsApp seguirá siendo manual.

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
- Los mensajes individuales y en lote mantendrán un tono cercano y empático. La urgencia se ajustará al nivel de rezago, al historial de interacciones y a las fechas límite confirmadas. Si el plazo vence hoy, el borrador destacará la fecha y ofrecerá un paso concreto de apoyo, sin reproches.
- Cada borrador individual o en lote tendrá en cuenta los pendientes actuales, las interacciones anteriores y los compromisos de recuperación del estudiante. Solo mencionará las actividades seleccionadas y respetará las reglas de contacto.
- Si el estudiante ya acordó entregar la actividad seleccionada el viernes y corresponde preparar un mensaje antes de esa fecha, el borrador respetará el acuerdo sin volver a pedir una fecha ni presentar el compromiso como vencido.
- Al preparar un mensaje individual o en lote desde una actividad, veré todas las actividades pendientes de cada estudiante seleccionadas por defecto. Podré elegir cuáles incluir en cada borrador sin alterar los demás ni las reglas de contacto.
- Si hay tres actividades vencidas y desmarco una, el mensaje solo mencionará las dos seleccionadas. Las tres seguirán pendientes y el rezago seguirá siendo crítico.
- Si selecciono a tres estudiantes que cumplen las reglas de contacto, se generan tres borradores personalizados. Editar uno deja los otros dos intactos. Preparar el lote no envía mensajes ni registra contactos.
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
- Con las siete entregas, el examen presentado y todas las notas disponibles, con un promedio ponderado de 69/100 veré «Finalización» y con 70/100 veré «Finalización exitosa». Una nota individual menor de 70 se puede compensar.
- Dado que falta una nota, cuando consulte el resultado, entonces veré «Evaluación pendiente» sin sustituirla por cero. Si aun con 100 en cada componente pendiente no alcanza 70, veré una alerta de riesgo únicamente en Desempeño académico.
- Fuera de alcance: emitir constancias o bloquear accesos.

---

**HU-5 · Medir el tiempo diario de seguimiento**

Como responsable de Student Success, quiero ver el tiempo acumulado del día y consultar el promedio diario durante el piloto y al cierre.

- Si trabajo 45 minutos, pauso 15, reanudo 30 y finalizo, el tablero muestra 75 minutos.
- Si inicio otro periodo de 45 minutos ese día, el total llega a 120 minutos y el cronómetro sigue contando sin alertas ni pausas automáticas al alcanzar o superar dos horas.
- Si cierro Success Tracker con el cronómetro activo, al volver podré confirmar o corregir la hora de finalización. El total diario usará la hora confirmada y contará ese periodo una sola vez.
- Si inicio a las 10:00, cierro a las 10:30, sigo en WhatsApp hasta las 10:45 y vuelvo a las 11:00, al confirmar las 10:45 se sumarán 45 minutos sin pausas.

---

**HU-6 · Consultar los indicadores durante el piloto**

Como responsable de Student Success, quiero consultar indicadores provisionales durante el piloto y evaluar el cumplimiento de las metas al cierre.

- Cada nuevo corte válido actualiza la finalización global y la recuperación según las reglas del certificado. Estar al corriente en un corte intermedio no equivale a finalizar.
- Al guardar o corregir un periodo del cronómetro, se recalcula el promedio de los días con seguimiento.
- La satisfacción muestra «Pendiente» hasta importar las respuestas de la encuesta de cierre.
- Antes del cierre, mostrar «Provisional» junto a los valores disponibles. Evaluar el cumplimiento de metas únicamente al cierre.

De los cuatro indicadores del piloto, el tablero principal muestra únicamente el tiempo promedio diario de seguimiento. El cronómetro y el tiempo acumulado del día se mantienen como controles operativos. La sección «Resultados del piloto» reúne los cuatro indicadores. La finalización global, la recuperación y la satisfacción se consultan únicamente en esa sección.

---

**HU-7 · Consultar la ficha individual del estudiante**

Al seleccionar a un estudiante desde el tablero principal, se abre su ficha en una pantalla independiente. Al regresar al tablero, se conservan los filtros y la posición de desplazamiento.

- La ficha incluye cinco secciones desplegables independientes. Son Información general, Desempeño académico, Actividades pendientes, Historial de interacciones y Compromisos de recuperación.
- Puedo abrir las cinco a la vez. Si cierro una, las otras cuatro permanecen abiertas. Si vuelvo a abrirla, las cinco quedan visibles.
- Información general muestra solo siete campos. Son nombre del estudiante, matrícula, grupo, mentor asignado, porcentaje de avance, nivel de rezago y última interacción. Para limitar los datos personales visibles, la ficha excluye el correo y el número de teléfono o WhatsApp.
- El indicador de riesgo académico y su alerta aparecen únicamente en Desempeño académico. Información general conserva el nivel de rezago.
- Al abrir una ficha, Información general y Actividades pendientes aparecen desplegadas. Desempeño académico, Historial de interacciones y Compromisos de recuperación aparecen cerradas.
- Al cambiar de estudiante, la ficha se abre en su estado inicial. No se recuerdan las secciones abiertas en consultas anteriores.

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

**Tasa de recuperación al cierre del curso** = (estudiantes que tuvieron rezago y alcanzaron «Finalización» o «Finalización exitosa» ÷ total de estudiantes que tuvieron rezago) × 100.

Contar a cada estudiante una sola vez en cada grupo, aunque haya tenido varios episodios de rezago. Ambos resultados cuentan por igual, independientemente del promedio ponderado. La recuperación parcial y estar al corriente en un corte intermedio no bastan para entrar en el numerador. El piloto anterior alcanzó el 71 % y la meta es mantener al menos ese porcentaje.

**Meta de finalización del certificado (≥ 90 %).** La sección «Resultados del piloto» muestra el porcentaje global sin desglose por resultado. Se cuenta una sola vez a cada estudiante con «Finalización» o «Finalización exitosa», independientemente del promedio ponderado.

**Finalización del certificado.** Con las siete entregas, el examen presentado y todas las notas disponibles, el resultado es «Finalización» si el promedio ponderado es menor de 70/100 y «Finalización exitosa» si es de 70/100 o más. Cada estudiante decide si participa en evaluaciones opcionales de plataformas externas. Esa decisión y sus resultados quedan fuera del seguimiento y no afectan los indicadores de finalización ni de recuperación.

Para comparar pilotos, queda por verificar si el 71 % histórico también incluyó a quienes finalizaron con menos de 70.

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
- **Finalización exitosa.** Un intento por componente. Se requieren las siete entregas, presentar el examen y obtener un promedio ponderado mínimo de 70/100. Una nota individual inferior a 70 se puede compensar.
- **Riesgo académico.** Para estimar la nota máxima posible, sumar los puntos ponderados conocidos y suponer 100 en cada componente pendiente. Si la entrega final recibe 10/100, el máximo sería 3.5 + 65 = 68.5. Esto merece una alerta aun con todas las entregas al corriente.

### Medición del piloto

**Satisfacción con Student Success.** El piloto anterior dejó menciones positivas en entrevistas, sin un porcentaje de satisfacción específico para el acompañamiento. La satisfacción se medirá únicamente en la encuesta de cierre del piloto.

**Fuente de la encuesta.** Student Success exportará las respuestas de Microsoft Forms a Excel y cargará el archivo en Success Tracker al cierre del piloto. Para calcular ambos porcentajes basta con leer la columna de satisfacción. La importación debe distinguir las seis opciones de las respuestas en blanco. Falta confirmar cómo aparecen las opciones en el archivo exportado.

La encuesta está en construcción. Se estima que la pregunta de satisfacción será la número 24. Se propone identificar la columna por el texto de la pregunta, sin depender de su posición. Si no hay una coincidencia única, Student Success confirmará la columna antes del cálculo.

**Pregunta propuesta para la encuesta de cierre**

¿Qué tan satisfecho(a) estás con el acompañamiento recibido por parte de Student Success durante el certificado?

Considera los mensajes de seguimiento, recordatorios y atención a tus dudas.

○ (1) Muy insatisfecho(a).

○ (2) Insatisfecho(a).

○ (3) Ni satisfecho(a) ni insatisfecho(a).

○ (4) Satisfecho(a).

○ (5) Muy satisfecho(a).

○ No identifico haber recibido acompañamiento.

**Satisfacción (CSAT).** Dividir el número de respuestas 4 o 5 entre el total de respuestas del 1 al 5 y multiplicar por 100. La meta es alcanzar al menos el 90 % al cierre del piloto.

**Acompañamiento no identificado.** Reportar por separado el porcentaje de quienes eligieron «No identifico haber recibido acompañamiento» sobre el total de respuestas a la pregunta, incluidas las seis opciones. Esta opción queda fuera del CSAT.

Ejemplo con 100 respuestas. Si 95 son numéricas y 90 de ellas son 4 o 5, el CSAT es 94.74 % y cumple la meta. El 5 % restante del total no identifica haber recibido acompañamiento.

**Promedio diario de seguimiento** = minutos de seguimiento acumulados durante el piloto ÷ número de días en que se realizaron actividades de seguimiento. Cada día con seguimiento cuenta una sola vez, aunque tenga varios periodos. Se excluyen los días sin actividad. La meta se cumple si el promedio al cierre es de 120 minutos o menos. Por ejemplo, con 150 minutos el lunes, sin seguimiento el martes y 90 minutos el miércoles, el promedio es de 120 minutos en dos días de seguimiento.

Student Success puede iniciar, pausar, reanudar y finalizar el cronómetro dentro de Success Tracker. El total diario suma los periodos activos de los tres cortes y del trabajo adicional, excluye las pausas y se conserva al iniciar otro periodo el mismo día. Incluir carga, revisión, contacto, elaboración de planes y trabajo fuera de horario. Medir aparte las cinco horas semanales dedicadas a producir 15–21 artes grupales. Comparar la finalización y la recuperación con el piloto anterior cuando coincidan los criterios. El tiempo de respuesta observado fue de 1 a 15 minutos. Medir el tiempo entre el recordatorio grupal y el contacto individual para evaluar el plazo provisional de 24 horas.

Si no se cumple la meta de tiempo, medir cada paso del proceso. Si disminuye la calidad, revisar los casos y mensajes antes de ampliar el uso. En las pruebas con datos ficticios, priorizar la compatibilidad del archivo y la calidad de los datos.

### 2026-12-21 · Seguimiento sin respuesta por WhatsApp

Con 1 o 2 entregas vencidas, tras 48 horas sin respuesta desde el primer envío, Student Success contacta a la persona mentora. Esta explica la situación al estudiante y le pregunta cómo puede apoyarle.

Si persiste el rezago sin respuesta, ambas partes continúan el seguimiento. En nivel crítico (3 o más entregas vencidas), el máximo de 3 seguimientos por semana aplica a Student Success. En este nivel, Student Success contacta a la persona mentora tras 24 horas sin respuesta desde el primer envío por WhatsApp.

### Tasa de recuperación sin casos de rezago

Si nadie tuvo rezago durante el curso, la sección «Resultados del piloto» muestra «Sin estudiantes con rezago» sin calcular ni mostrar un porcentaje.

### Tasa de recuperación con cero finalizaciones

Si hubo estudiantes con rezago y ninguno de ellos alcanzó «Finalización» ni «Finalización exitosa», la sección «Resultados del piloto» muestra «0 % de recuperación».
