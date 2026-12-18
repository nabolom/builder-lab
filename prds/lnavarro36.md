# PRD · Acompañador de acuerdos

**Autor:** lnavarro36 · **Versión:** 1.0 · **Fecha:** 2026-12-11 · **Sesión:** 1

---

## 1. Problema

> **Transferencia:** pasar un proyecto estratégico de la universidad (plan de transformación, conducido por los comités directivos) a los equipos de operación que lo van a operar en el día a día.

El líder de transferencia no logra convertir los acuerdos de las sesiones de seguimiento en un reporte de avance,
porque los acuerdos quedan repartidos en minutas de Word (SharePoint), grabaciones y chat de Teams, y correos de Outlook,
cada semana (~12 sesiones al mes en 3 proyectos). Hoy lo resuelve con minutas hechas con Claude y correos a mano,
y eso le cuesta ~4 h por sesión (estimación) y un reporte quincenal que no se ha podido mandar.

**Dueño del problema:** líder de transferencia, área de seguimiento de proyectos en transferencia.
**Evidencia:**
- Minuta en 8 a 10 de 12 sesiones al mes; en el resto los acuerdos quedan en el chat de Teams.
- El reporte quincenal de avance no se ha podido mandar; lo piden dos direcciones, y notaron que no llega.
- El comité directivo no tiene visibilidad real del avance de las transferencias; hay proyectos con años de retraso y una inversión significativa.
- Hay 2 personas de tiempo completo dedicadas al seguimiento.
- Planner y Excel ya se intentaron y fallaron porque dependían de que cada equipo los actualizara.

## 2. Usuario

**Primer usuario:** líder de transferencia.
**Momento del día:** en cada sesión de seguimiento agendada (una por semana por proyecto) y en la hora siguiente.
**Qué sabe hacer:** usa Teams, SharePoint, Outlook y Claude a diario. No programa.

## 3. Propuesta

El Acompañador de acuerdos permite visualizar los acuerdos de los equipos operativos una hora después de cada
sesión de seguimiento, sin abrir documentos de Word ni revisar transcripciones de sesiones previas.

## 4. Alcance (máximo 3 funciones)

1. **Registrar los acuerdos:** hacer la minuta de cada sesión a partir de la transcripción, con responsable y fecha por acuerdo, y marcar su estado en la siguiente sesión.
2. **Redactar el correo** de acuerdos con el tag de las tareas de cada persona.
3. **Construir el reporte quincenal** de avance por proyecto: timeline con los hitos del plan de transferencia, tareas hechas, tareas planeadas y problemas.

## 5. Fuera de alcance (versión 1)

- Los equipos operativos no entran al producto; solo el líder de transferencia.
- El producto no manda correos; solo los redacta. Los envía el líder de transferencia desde Outlook.
- El producto no se conecta a Teams; el líder carga la transcripción a mano. Siguiente versión, si la métrica se cumple.
- El producto no lee el archivo del plan de transferencia; el líder captura los hitos (nombre y fecha) a mano.
- No se guardan direcciones de correo ni datos de personas en el producto ni en el repositorio. En el programa se usan transcripciones de prueba.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Sesiones de seguimiento con directores en que se usa el reporte | 0 (el reporte no se manda) | al menos 3 de 5 | próximas 5 sesiones quincenales con directores |
| Tiempo del líder de transferencia por sesión | ~4 h (estimación, por medir) | menos de 1 h | Demo Day, enero 2027 |

## 7. Supuesto riesgoso

**Creemos que** el equipo de seguimiento usaría el producto cada quincena en lugar del proceso artesanal, y que los directores usarían el reporte.
**Si es falso,** el producto se suma a Planner y Excel como otra herramienta que nadie abre.
**Lo sabríamos porque** en las próximas 5 sesiones con directores el reporte se usa en 1 o menos. (2 de 5 = zona gris: revisar antes de decidir.)

## 8. IA, regla o híbrido

**Decisión:** híbrido. La IA vive en un solo lugar (HU-1); todo lo demás es regla.
**Por qué:** sacar acuerdos de una transcripción exige entender lo que la gente quiso decir, aunque lo diga de formas distintas; eso no se puede escribir como pasos. Correo, estado y reporte solo acomodan datos que ya existen.

| Historia | Decisión | Qué hace cada parte |
|---|---|---|
| HU-1 · Minuta | Híbrido | La IA propone acuerdos y asistentes; la regla valida; la persona revisa la redacción |
| HU-2 · Correo | Regla | Plantilla con los datos de la minuta revisada |
| HU-3 · Estado | Regla + persona | La persona marca el estado y la razón si está atorado; la regla calcula la alerta "vencido" |
| HU-4 · Reporte | Regla | Junta hitos, acuerdos, estados y razones en bloques fijos |

**Qué hace la IA:** extraer acuerdos y asistentes de una transcripción.
**Qué recibe:** el texto de la transcripción de una sesión (de prueba en el programa).
**Qué devuelve:** lista de acuerdos con redacción, responsable y fecha, y lista de asistentes. Si un dato no se dijo, lo deja vacío; nunca lo rellena.
**Qué valida la regla:** que cada acuerdo tenga redacción no vacía, responsable y una fecha válida. Si falta algo, lo marca "falta información".

**Alerta de vencido:** no es un estado. El estado (cumplido, pendiente, atorado) lo marca la persona; la alerta la calcula el producto: aparece si la fecha del acuerdo ya pasó y su estado no es "cumplido".

Casos de prueba (resueltos a mano, con hoy = 11 de diciembre):

| Fecha del acuerdo | Estado | ¿Alerta de vencido? |
|---|---|---|
| 5 de diciembre | pendiente | sí |
| 5 de diciembre | cumplido | no |
| 18 de diciembre | atorado | no (aparece en problemas por estar atorado) |

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| La IA inventa o tuerce un acuerdo (responsable o fecha que nadie dijo) | técnico | El líder revisa la minuta antes del correo; el producto marca "falta información" y no rellena datos |
| No tener acceso a las transcripciones (dependen del líder de portafolio) | datos | En el programa, transcripciones de prueba; para uso real, acordar que se compartan el mismo día |
| Que los líderes de transferencia no lo usen | adopción | Supuesto C con criterio de muerte; probarlo en una sesión real desde la primera versión |

---

## Historias de usuario

**HU-1 · Generar la minuta con acuerdos**
Como líder de transferencia, quiero cargar la transcripción de una sesión y obtener la lista de acuerdos con responsable y fecha para saber qué tiene que hacer cada equipo de operación sin revisar la transcripción completa.
- Dado que el líder de transferencia tiene la transcripción de una sesión, cuando la carga en el producto, entonces ve la minuta con la lista de asistentes y la lista de acuerdos, cada uno con responsable y fecha, y puede corregir cualquiera antes de guardarla.
- Dado que en la transcripción hay un acuerdo sin responsable o sin fecha, cuando el producto genera la minuta, entonces muestra el acuerdo marcado como "falta información", indica quién lo mencionó en la sesión y no rellena el dato faltante.
- Fuera de alcance: leer audio o video (solo texto), conectarse a Teams, redactar el correo.

**HU-2 · Redactar el correo de acuerdos**
Como líder de transferencia, quiero que el producto redacte el correo con el tag de las tareas de cada persona para que cada responsable reciba sus acuerdos el mismo día de la sesión.
- Dado que el líder de transferencia ya revisó y guardó la minuta, cuando pide el correo, entonces ve un borrador con los acuerdos agrupados por responsable, cada uno con su fecha, listo para copiar a Outlook y enviarlo él.
- Dado que la minuta tiene acuerdos marcados como "falta información", cuando el producto redacta el correo, entonces los incluye en una sección aparte marcada "por confirmar", y el líder de transferencia decide a quién buscar antes de enviar.
- Fuera de alcance: enviar el correo, guardar direcciones de correo, conectarse a Outlook.

**HU-3 · Marcar el estado de los acuerdos**
Como líder de transferencia, quiero marcar cada acuerdo como cumplido, pendiente o atorado durante la sesión de seguimiento para que el reporte muestre dónde se atora la transferencia.
- Dado que hay acuerdos guardados de sesiones anteriores de un proyecto, cuando el líder de transferencia abre el proyecto en la sesión de seguimiento, entonces ve los acuerdos abiertos y puede marcar cada uno como cumplido, pendiente o atorado.
- Dado que un acuerdo ya pasó su fecha y sigue sin marcar como cumplido, cuando el líder abre el proyecto, entonces el acuerdo conserva su estado y muestra además la alerta "vencido".
- Dado que el líder marca un acuerdo como atorado, cuando lo guarda, entonces el producto le pide una línea con la razón y no guarda el estado sin ella.
- Fuera de alcance: que los equipos operativos marquen sus propios acuerdos; revisar correos u otros medios para cambiar el estado.

**HU-4 · Construir el reporte quincenal**
Como líder de transferencia, quiero construir un reporte de avance quincenal por proyecto para que los directores puedan identificar problemas y bloqueos y ayudar a destrabarlos.
- Dado que hay minutas guardadas de las sesiones de la quincena y hitos capturados del plan de transferencia, cuando el líder de transferencia pide el reporte de un proyecto, entonces ve un timeline con los hitos y tres bloques: problemas (atorados con su razón, y vencidos), tareas hechas, tareas planeadas.
- Dado que el proyecto no tiene hitos capturados, cuando el líder pide el reporte, entonces el reporte se genera sin timeline y avisa "faltan los hitos del plan de transferencia".
- Dado que en la quincena hubo una sesión de seguimiento sin minuta guardada, cuando el líder pide el reporte, entonces el reporte indica "falta la minuta de la sesión del <fecha>" y no la da por vacía.
- Fuera de alcance: enviar el reporte, juntar todos los proyectos en un solo reporte, leer el archivo del plan, que la IA redacte las razones (siguiente versión).

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.
