# PRD · Gestor de experimentación Multicampus

**Autora** · lizgzz
**Versión 1.1** · 18 de diciembre de 2026 · Propuesta pendiente de validación con el equipo de Service Design.

La versión 1.0 fue aprobada el 10 de diciembre de 2026. Esta revisión se apoya en el marco metodológico 1.0 y en la descripción de las tres pantallas, disponibles en el repositorio `gestor-experimentacion-multicampus` bajo `docs/marco-metodologico-experimentacion.md` y `docs/pantallas.md`. El marco es la referencia complementaria para las definiciones, catálogos y reglas de decisión.

## 1. Problema

Para revisar una experimentación de Presencial Multicampus, Service Design debe cruzar el Backlog de Excel, la planeación, los instrumentos y los resultados. Cuando falta el vínculo con los ID originales, cuesta reconstruir qué versión de una hipótesis se probó, qué evidencia respaldó la decisión y si la propuesta llegó a implementarse. La frecuencia y el tiempo de reconstrucción están por medir.

## 2. Usuario

La primera usuaria propuesta es lizgzz, del equipo de Service Design. El uso es interno. El equipo planea, ejecuta, analiza y aprueba. Una persona puede asumir varias responsabilidades, incluida la revisión de su propio análisis. El MVP registra quién intervino en cada decisión.

## 3. Propuesta

Conectar cada hipótesis del Backlog con sus versiones, experimentos, criterios de éxito, evidencias, aprendizajes y decisiones para consultar su evolución, fundamentar su validación, generar un reporte y seguir la implementación de mejoras en la experiencia Multicampus.

## 4. Alcance del MVP

### Primer MVP funcional · Demo 2

**Backlog → Ficha de experimento → Resultados y validación**. Demo 2 es la referencia metodológica. El recorrido usa exclusivamente datos de ejemplo ficticios, incluidas fuentes y personas simuladas. No se publicarán datos personales, resultados internos, enlaces privados ni materiales sensibles.

Se parte de hipótesis y un experimento ya vinculados. El equipo localiza una hipótesis por ID, consulta la planeación y la ejecución, revisa criterios y evidencias, aprueba un resultado individual y registra una decisión de continuidad. En la misma tercera pantalla realiza una revisión global manual, aunque solo exista un experimento. Regresa al Backlog para comprobar el estado vigente.

**Solo la aprobación humana de la conclusión global actualiza el estado global del Backlog.** Aprobar un resultado individual permite revisar la conclusión global. El equipo puede establecerla, ratificarla o modificarla con justificación. El último resultado, un promedio o el recorrido por mecanismos nunca determinan el estado automáticamente.

### Alcance completo de los tres bloques

El primer recorrido es la etapa 1 del núcleo. Puede probarse antes de completar la importación, la edición integral y el seguimiento histórico.

| Bloque | Etapa | Entrega |
|---|---|---|
| 1. Núcleo de experimentación | 1 | Primer MVP funcional con Demo 2, aprobación individual, validación global manual y continuidad. |
| 1. Núcleo de experimentación | 2 | Importar Excel, registrar, crear y editar hipótesis y experimentos, buscar, filtrar y gestionar vínculos múltiples. |
| 1. Núcleo de experimentación | 3 | Completar fichas por mecanismo, variables, instrumentos, criterios, indicadores y reporte básico. |
| 2. Trazabilidad y aprendizaje acumulado | 4 | Versiones y derivaciones, bitácora, comparación entre planeación y ejecución, revisión de evidencia acumulada y consulta de decisiones históricas. |
| 3. Implementación y escalamiento | 5 | Seguimiento manual de propuestas aprobadas dentro de Resultados y validación. |

### Reglas comunes

- Seleccionar mecanismos según qué queremos aprender, participantes, condiciones y recursos. Garage prioriza factibilidad técnica, logística y metodológica. Demo explora deseabilidad y experiencia simulada. Piloto observa funcionamiento, efectividad y sostenibilidad en operación real. Sus propósitos admiten otras dimensiones.
- Permitir uno o varios mecanismos previstos y conservar los realmente utilizados. Se puede comenzar en cualquiera, combinarlos, repetir, omitir pasos o regresar. Cada experimento puede vincular varias hipótesis y cada versión puede participar en varios experimentos.
- Cada hipótesis tiene criterios críticos y deseables propios del experimento, sin umbrales universales. Distinguir Pendiente de evaluación, Cumplido, Parcialmente cumplido, No cumplido, Evidencia insuficiente y Sin evidencia disponible.
- Usar los cinco estados del marco en la validación individual y global. Son Por validar, Parcialmente validada, Validada, No validada e Inconclusa. Registrar por separado el avance del análisis, el estado operativo, la continuidad y la implementación.
- Conservar la evidencia, el razonamiento, las condiciones, quién analizó y aprobó, la fecha y los próximos pasos. Cada decisión se puede reconstruir incluso cuando se ratifica el estado vigente.

## 5. Fuera de alcance

Para versiones futuras quedan el análisis de patrones y contradicciones con IA, borradores automáticos, dashboard de portafolio, consolidados por piloto, integraciones con encuestas y repositorios, formularios avanzados, comparación visual de versiones, permisos avanzados y automatizaciones. Se admiten referencias externas autorizadas. La administración de tareas, dependencias y cargas de trabajo queda fuera del propósito del Gestor.

## 6. Métrica y supuesto a probar

**Trazabilidad · métrica principal.** El 100 % de los criterios revisados de las hipótesis de referencia debe tener fuente y resultado consultables o la marca explícita «Sin evidencia disponible». Calcular la proporción sobre el total revisado y mostrar aparte cuántos siguen pendientes de evaluación. Si aún no se revisó ninguno, indicar que la métrica está pendiente. La evidencia insuficiente conserva fuente, resultado observado y limitación. La cobertura documental no determina la validación.

**Eficiencia · indicador secundario.** Medir por separado preparación, registro y análisis, revisión y validación, generación del reporte y reconstrucción del historial. La línea base y la meta de reducción quedan por medir y acordar.

**Supuesto a probar.** Otra persona puede reconstruir qué se probó, qué faltó medir y por qué se decidió a partir del registro. El supuesto falla si falta la fuente o condición explícita de un criterio revisado o si hay que volver a cruzar documentos para entender la justificación. En las etapas posteriores se comprobará también la versión evaluada y el destino de la propuesta.

## 7. IA o reglas

El MVP usa reglas verificables para importar, relacionar, filtrar, calcular indicadores y generar el reporte básico a partir de campos estructurados. El equipo interpreta contradicciones y aprueba la validación, la continuidad y la implementación. Una versión futura podrá sugerir patrones y conclusiones con fuentes verificables, siempre bajo revisión humana.

## 8. Riesgos

| Riesgo | Respuesta |
|---|---|
| Cambios de columnas o ID en Excel | Validar la estructura, conservar el origen y mostrar errores de importación. |
| Fuentes incompletas o mediciones indirectas | Distinguir ausencia, insuficiencia y revisión pendiente. Registrar limitaciones. |
| Exposición de datos | Usar datos ficticios en el repositorio y el primer recorrido. Reservar fuentes reales autorizadas para un entorno interno. |
| Pérdida del historial o interpretación incorrecta | Vincular la versión evaluada y separar las aprobaciones individual y global. |
| Captura excesiva | Priorizar el recorrido de referencia, medir el esfuerzo y revisar qué campos ayudan a decidir. |

## Historias de usuario

### HU-1 · Conservar el origen del Backlog

Como integrante de Service Design, quiero importar, consultar y editar hipótesis para conservar su origen y saber qué se ha probado.

- Al importar el Excel de prueba con la estructura acordada, puedo consultar todos los ID y campos originales, editar una hipótesis y registrar otra con varios mecanismos previstos. Veo el estado global, los mecanismos utilizados y el historial disponible.
- Si falta una columna requerida o hay un ID duplicado en el archivo, se identifica el problema y se evita crear registros ambiguos.

### HU-2 · Vincular hipótesis con experimentos

Como responsable de planeación, quiero vincular versiones de hipótesis para saber qué se evaluará en cada experimento.

- Puedo seleccionar varias hipótesis desde el Backlog o vincularlas después desde una ficha. Consulto los vínculos en ambos sentidos, incluso si una hipótesis participa en otra prueba.
- Puedo asignar variables personalizadas, varios instrumentos, indicadores, metas y criterios críticos o deseables por hipótesis. El mecanismo habilita campos específicos sin limitar qué se evalúa.
- Si un ID no existe, veo cuál corregir y los vínculos válidos se conservan.

### HU-3 · Registrar evidencia y generar un reporte

Como analista, quiero documentar resultados por criterio para sustentar una conclusión individual.

- Puedo distinguir criterios pendientes, sin fuente o con evidencia insuficiente, consultar los críticos incumplidos y aprobar una conclusión individual justificada para la versión probada.
- El reporte básico muestra criterio, fuente, resultado y base cuando aplique, o la ausencia explícita de evidencia. Conserva las decisiones aprobadas y sus condiciones.

### HU-4 · Gestionar la validación global

Como integrante del equipo, quiero revisar la evidencia aplicable para decidir qué podemos concluir sobre la hipótesis.

- Al aprobar un resultado individual, el estado global permanece intacto. Puedo revisar desde la primera prueba condiciones, coincidencias, diferencias, contradicciones y limitaciones disponibles.
- Al aprobar manualmente una conclusión global fundamentada, puedo establecer, ratificar o cambiar el estado. El Backlog refleja la última aprobación aplicable y se conserva el historial de revisiones.

### HU-5 · Documentar la continuidad

Como responsable de la decisión, quiero dejar constancia de cómo continuará la propuesta.

- Puedo aprobar avanzar, repetir, ajustar, realizar una nueva experimentación, implementar o descartar, registrando justificación, riesgos, aprendizajes, responsables, fecha y próximos pasos.
- Los incumplimientos críticos quedan destacados para su análisis. Ningún porcentaje decide la continuidad ni altera la validación.

### HU-6 · Conservar la evolución de las hipótesis

Como integrante del equipo, quiero consultar cómo cambió una hipótesis y por qué.

- Un refinamiento conserva el ID y genera otra versión. La evidencia y las conclusiones anteriores siguen vinculadas a su versión. El equipo revisa y documenta si la validación sigue siendo aplicable antes de adoptarla para la nueva versión.
- Una reformulación genera otro ID enlazado al original sin heredar su validación. En ambos casos consulto hallazgo, justificación, fecha, responsable y experimentos por versión.

### HU-7 · Documentar la ejecución

Como responsable de ejecución, quiero comparar lo planeado con lo ocurrido para interpretar los resultados.

- Si cambian los participantes, la configuración, la metodología o los instrumentos, puedo consultar ambos registros y documentar causas, incidencias y efectos en la bitácora sin modificar la hipótesis.

### HU-8 · Dar seguimiento a la implementación

Como integrante del equipo, quiero saber si una propuesta aprobada llegó a aplicarse.

- En Resultados y validación puedo vincular propuesta, hipótesis, experimentos, evidencias, decisión, justificación, alcance parcial o total, periodo o piloto, área, responsables, acciones y entregables.
- Actualizo manualmente el estado entre Aprobada para implementar, En implementación, Implementada, Suspendida y Cancelada. La aprobación por sí sola no acredita la ejecución.

## Flujo principal del MVP y ejercicio del 11 de diciembre

El ejercicio del Gremio del 11 de diciembre de 2026 planteó tres pantallas navegables y una ruta con datos de ejemplo. El primer MVP funcional amplía ese antecedente con decisiones registradas.

| Pantalla | Comprobación con Demo 2 |
|---|---|
| Backlog | Localizar una hipótesis por ID, consultar el estado global y abrir el experimento vinculado. Debe poder consultarse en móvil sin zoom. |
| Ficha de experimento | Revisar objetivo, mecanismo, estado operativo, versiones, criterios, planeación y ejecución. |
| Resultados y validación | Contrastar un criterio con fuente, otro sin evidencia y otro pendiente. Aprobar el resultado individual, revisar la conclusión global y registrar la continuidad. Volver al Backlog y verificar tanto un cambio como una ratificación en pruebas separadas. |

La ruta de consulta prevista `GET /api/experimentos/[id]/resultados` alimenta la tercera pantalla con el experimento, las hipótesis y los criterios con evidencia o disponibilidad. La vista contempla carga, vacío y error.

## Primer encargo al agente (modo plan)

> Propón cómo verificar el recorrido ficticio de Demo 2 por las tres pantallas. Incluye la comprobación de que solo la aprobación global humana cambia el estado del Backlog. Describe pasos y criterios de aceptación sin escribir código.
