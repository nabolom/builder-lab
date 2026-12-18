# PRD · Gestor de experimentación Multicampus

**Autora:** lizgzz · **Versión:** 1.0 aprobada · **Fecha:** 2026-12-10

## 1. Problema

Cada vez que Service Design revisa un experimento de Presencial Multicampus, tiene que cruzar el backlog de Excel, la planeación, los instrumentos y los resultados para reconstruir qué hipótesis se quiso probar, con qué evidencia y qué se decidió. En el demo de referencia, la relación con los ID del backlog no estaba registrada. La frecuencia y el tiempo de reconstrucción están por medir.

## 2. Usuario

**Primera usuaria propuesta:** lizgzz, del equipo de Service Design. Usará el gestor al preparar un experimento y al revisar sus resultados con el equipo. El uso es interno.

## 3. Propuesta

Conectar cada hipótesis del backlog con sus experimentos, criterios, evidencias y decisiones para consultar el historial y generar un reporte de seguimiento.

## 4. Alcance del MVP

1. **Backlog:** importar el Excel actual, conservar sus ID y campos de origen, y consultar, registrar y editar hipótesis.
2. **Planeación:** crear fichas para Garage, Demo y Piloto. Una hipótesis puede vincularse con varios experimentos y cada experimento con varias hipótesis.
3. **Resultados y seguimiento:** registrar resultados y referencias a evidencia por criterio, consultar y actualizar la validación con aprobación humana y generar un reporte básico de experimento. El estado operativo del experimento se registra por separado del estado de validación de la hipótesis.

El historial de validación admite **por validar, parcialmente validada, validada, no validada e inconclusa**. Cada cambio aprobado registra la justificación y los siguientes pasos.

## 5. Fuera de alcance

- Identificación automática de patrones y generación de conclusiones o reportes con IA.
- Dashboard de portafolio y reportes consolidados por piloto.
- Integraciones con encuestas o con el repositorio de hallazgos. Se podrán registrar identificadores externos de referencia.

## 6. Métrica y supuesto a probar

**Trazabilidad (métrica principal):** 100% de los criterios revisados de las hipótesis vinculadas al demo de referencia debe tener una fuente y un resultado consultables, o estar marcado como sin evidencia disponible. **Línea base:** por medir en el flujo actual.

**Eficiencia (indicador secundario):** medir por separado el tiempo de análisis de resultados, revisión y validación de hipótesis, y generación del reporte. La línea base y la meta de reducción quedan por medir y acordar. Más adelante se comparará el mismo recorrido con asistencia de IA y revisión humana.

**Supuesto riesgoso:** registrar la evidencia por criterio permite reconstruir qué se probó, qué faltó medir y qué decisión tomó el equipo a partir del reporte. El supuesto falla en la prueba si queda algún criterio sin fuente ni estado explícito, o si un integrante del equipo debe volver a cruzar los documentos para reconstruir la justificación de una conclusión registrada.

## 7. IA o reglas

**MVP con reglas:** importar, relacionar, calcular indicadores, registrar estados y generar el reporte básico desde campos estructurados.

**Visión futura:** usar IA para agrupar respuestas abiertas, detectar patrones, contrastar resultados con los criterios de cada hipótesis y proponer conclusiones con referencias verificables. Generar automáticamente borradores de reportes por experimento y consolidados por piloto, con indicadores calculados mediante reglas y síntesis de la evidencia. Una persona del equipo revisa los borradores y aprueba las conclusiones y el estado de validación.

## 8. Riesgos

| Tipo | Riesgo y respuesta |
|---|---|
| Técnico | Los encabezados o ID cambian entre versiones del Excel. Conservar la referencia de origen y mostrar errores de importación. |
| Datos | Faltan fuentes para algunos criterios o una pregunta mide solo una aproximación. Registrar esos límites. Probar en el entorno interno con fuentes autorizadas y usar datos de prueba en el repositorio. |
| Adopción | Registrar evidencia añade trabajo al cierre. Medir el tiempo con el demo de referencia y revisar qué campos usa el equipo para decidir. |

---

## Historias de usuario

**HU-1 · Conservar el origen del backlog**  
Como integrante de Service Design, quiero importar las fichas del Excel y consultar, registrar o editar hipótesis para mantener su historial de origen.  
Criterios de aceptación:
- Dado un Excel de prueba con la estructura del backlog revisado, cuando lo importo, entonces puedo consultar todos sus registros con sus ID y campos de origen, editar una hipótesis existente y registrar otra.
- Dado un archivo con una columna requerida ausente o un ID repetido dentro del archivo, cuando lo importo, entonces el gestor muestra el problema y evita crear registros ambiguos.

Fuera de alcance de esta historia: importar archivos con estructuras arbitrarias.

**HU-2 · Vincular hipótesis con experimentos**  
Como integrante de Service Design, quiero crear una ficha y asociarle hipótesis para saber qué se pretende probar en cada experimento.  
Criterios de aceptación:
- Dadas hipótesis de prueba, cuando creo la ficha de un demo y selecciono varias, entonces puedo consultar los vínculos desde la ficha y desde cada hipótesis, incluida una hipótesis vinculada a otro experimento.
- Dado un ID de hipótesis que no existe en el gestor, cuando intento vincularlo, entonces veo qué referencia debo corregir y la ficha conserva sus vínculos válidos.

Fuera de alcance de esta historia: sincronización con otros repositorios de información.

**HU-3 · Registrar evidencia y generar un reporte**  
Como integrante de Service Design, quiero registrar qué se midió y aprobar una conclusión para que otra persona pueda seguir la evidencia de una decisión.  
Criterios de aceptación:
- Dada una hipótesis vinculada al demo de prueba, cuando registro un resultado, entonces el reporte muestra el criterio, la fuente, el resultado y su base cuando aplica. Una persona del equipo puede revisar la propuesta y registrar el estado de validación y la justificación.
- Dado un criterio sin fuente disponible, cuando genero el reporte, entonces el criterio aparece con esa condición y el gestor conserva el estado de validación que haya aprobado el equipo.

Fuera de alcance de esta historia: análisis automático de comentarios y conclusiones generadas por IA.

## Flujo principal del MVP y ejercicio del 11 de diciembre

| Pantalla | Qué ve y qué hace la persona |
|---|---|
| **Backlog** | Consulta las hipótesis, localiza una por ID y abre su detalle. Es la entrada del recorrido y se plantea para móvil. |
| **Ficha de experimento** | Abre un demo de ejemplo, consulta su objetivo, tipo y estado operativo, y revisa qué hipótesis se vincularon. |
| **Resultados y validación** | Abre una hipótesis del experimento y consulta sus criterios, resultados, referencias de evidencia y decisión. Un criterio sin fuente aparece con esa condición. |

**Ruta de API:** `GET /api/experimentos/[id]/resultados`. Alimenta la pantalla de Resultados y validación con el experimento, sus hipótesis vinculadas y sus criterios con evidencia o estado de disponibilidad. El ejercicio usa datos de ejemplo y contempla estados de carga, vacío y error.

**Preparación documentada por el Gremio:** PRD actualizado, cuenta de Figma y producto corriendo en local. La evidencia indicada en la guía de pre-work es la captura de `npm run dev` y el enlace al PRD. El entregable de la sesión son tres pantallas navegables y una ruta de API con datos de ejemplo.

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
