# PRD · Programación académica multicampus

**Autor:** Irma González · **Versión:** 1.0 · **Fecha:** 2026-12-11 · **Sesión:** 1 (cierre) → 2

---

## 1. Problema

El equipo de central que coordina la programación académica multicampus pierde ~3 semanas rearmando la oferta
(~20 de 35 grupos afectados) porque no puede confirmar a tiempo cuántos alumnos aporta cada campus a cada
grupo-certificado, cada periodo (P5 y P6, separados por una semana). Hoy lo resuelve con un Excel compartido, correos,
sesiones 1 a 1 y apoyo de la dirección de operación académica, y eso le cuesta ~6 semanas de ciclo, sesiones de
corrección con ~15 campus (30-60 min, hasta 2 por campus) y grupos que se cierran o se vuelven presenciales chicos
sin el margen de eficiencia.

**Dueño del problema:** Líder de Operación Multicampus (central, vicerrectoría académica).
**Evidencia:** ciclo pasado: ~3 semanas de rearmado, ~20 de 35 grupos afectados, ~15 campus con sesión de corrección.

## 2. Usuario

**Primer usuario:** Líder de Operación Multicampus (central).
**Momento:** cuando la dirección nacional de profesional libera la oferta del siguiente periodo (llega en Excel);
la carga en la herramienta y abre la captura a los campus.
**Qué sabe hacer:** maneja Excel; por confirmar (el puesto es nuevo).
**Usuario clave del supuesto:** director de nivel profesional de cada campus (31). Confirma cuántos alumnos podría
registrar por certificado.
*Puede cambiar con las primeras pruebas; se revisa en la sesión 4.*

## 3. Propuesta

La herramienta permite que la Líder de Operación Multicampus cargue desde Excel la oferta del periodo y que cada
director de nivel profesional confirme ahí cuántos alumnos podría registrar en cada certificado y con qué certeza,
sin que central tenga que adivinar ni perseguir el dato campus por campus.

## 4. Alcance (máximo 3 funciones)

1. **Abrir el periodo y capturar la demanda.** La Líder carga el Excel de oferta; cada director captura, por
   certificado, alumnos, certeza (alta / media / baja) y turno (mañana / tarde / ambos).
2. **Proponer grupos.** La herramienta junta campus por certificado respetando los parámetros y el turno compatible.
   La Líder ajusta parámetros y aprueba excepciones.
3. **Confirmar grupos con los campus.** Cada campus ve en qué grupos quedó y confirma o rechaza; la Líder ve quién
   falta. Incluye recordatorios automáticos por correo de captura y confirmación pendientes (**riesgo de tiempo**).

**Parámetros (todos ajustables por la Líder; son hipótesis):**

| Parámetro | Valor inicial |
|---|---|
| Alumnos que aporta cada campus | 4 a 12 (fuera de rango: se guarda con aviso) |
| Campus por grupo | 2 a 6 |
| Alumnos totales por grupo | mínimo 8 (probablemente suba a 12), máximo 36 |

**Niveles de certeza:**
- **Alta:** los alumnos ya expresaron interés o están preinscritos.
- **Media:** hay alumnos en el semestre correcto, pero no se les ha preguntado.
- **Baja:** es una estimación; depende de algo que el campus no controla (por ejemplo, que abra la carrera).

## 5. Fuera de alcance

- Recomendación de horario (días y horas) y restricción de aulas multicampus por campus
  (ej.: un campus con 2 aulas no puede tener 3 sesiones a la misma hora). → **Siguiente fase.**
- Inscribir alumnos: pasa después y en otro sistema.
- Conectarse al sistema escolar oficial.
- Que la dirección nacional cargue la oferta directo: carga la Líder para reducir errores.

**Siguiente fase (objetivo: antes de la corrida de marzo 2027):** recomendación de horario que funcione a todos los
campus del grupo (ej.: si Hermosillo, que solo da profesional en la tarde, entra a un grupo, el horario inicial le
funciona) y restricción de aulas multicampus.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Campus que completan su captura antes de la fecha límite | por medir | 26 de 31 | corrida de marzo 2027 |
| Campus que la llenan sin recordatorio humano (los automáticos no cuentan) | por medir | 15 de 31 | corrida de marzo 2027 |
| Cambios hechos en la herramienta | ~0 % (todo por correo) | 85 %, y 100 % de los críticos | corrida de marzo 2027 |
| Campus con sesión 1 a 1 de corrección | ~15 | 6 a 8 | corrida de marzo 2027 |
| Ciclo de confirmación | ~6 semanas | ~3 semanas | corrida de marzo 2027 |

Cambio crítico: el que obliga a bajar un campus porque el grupo sale de los márgenes.

## 7. Supuesto riesgoso

**Creemos que** los directores de nivel profesional usarán la herramienta en vez de contestar por correo o no contestar.
**Si es falso,** central sigue persiguiendo el dato a mano y la herramienta no supera al Excel con columna de certeza.
**Lo sabríamos porque** 12 o menos de 31 campus la usan, o las reuniones y el seguimiento 1 a 1 aumentan frente al
ciclo actual.

## 8. IA, regla o híbrido

**Decisión:** por decidir en `/ia-o-regla` (sesión 2).
**Punto de partida:** proponer grupos y comparar turnos parecen **regla** (sumas y condiciones verificables).
Candidata a IA: interpretar respuestas ambiguas de los campus ("unos 8, depende de si abre la carrera").

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| Los grupos que propone la herramienta no son grupos reales | técnico | Probar con datos de prueba que imiten el ciclo pasado y comparar contra los grupos que se abrieron. |
| El nivel de certeza no ayuda a decidir el seguimiento | producto | Tres niveles con significado claro; al cierre del ciclo, comparar certeza capturada contra inscripción real. |
| Los directores no llenan la información | adopción | Captura mínima (alumnos, certeza, turno); probar con 3 a 5 directores antes de marzo; criterio de muerte. |
| Los recordatorios automáticos no alcanzan para el Demo Day | tiempo | Funciones 1 a 3 primero; si no da tiempo, pasan a la siguiente fase sin romper el resto. |
| Correos de directores y Excel real son datos sensibles | datos | En la base de datos, nunca en el repo; para construir, datos de prueba con las mismas columnas. |

---

## Historias de usuario (ordenadas por riesgo)

**HU-1 · Capturar la demanda del campus**
Como director de nivel profesional, quiero capturar por certificado cuántos alumnos podría aportar, con qué certeza
y en qué turno, para que central sepa con qué cuenta sin perseguirme por correo.
- Dado que el periodo está abierto, cuando entro, veo los certificados y capturo alumnos, certeza y turno, y guardo.
- Dado que ya guardé, cuando regreso antes de la fecha límite, puedo cambiar mi captura y queda la fecha del último cambio.
- Dado que dejo vacía la certeza o el turno, cuando guardo, veo qué falta y ese renglón no se guarda.
- Dado que capturo menos de 4 o más de 12 alumnos, cuando guardo, se guarda con el aviso "fuera del rango por campus; central decidirá si es excepción".
- Dado que pasó la fecha límite, cuando entro, veo mi captura solo para lectura y el aviso "la captura cerró; contacta a central".
- Fuera de alcance: horario exacto, inscribir alumnos.

**HU-2 · Proponer grupos**
Como Líder de Operación Multicampus, quiero que la herramienta me proponga qué campus se juntan en cada
grupo-certificado para armar la oferta en días, no en semanas.
- Dados los datos capturados y los parámetros vigentes, cuando pido la propuesta, veo por certificado: campus, alumnos por campus, total, turno y certeza de cada campus.
- Dado que cambio un parámetro (ej.: mínimo total de 8 a 12), cuando pido la propuesta otra vez, los grupos se recalculan.
- Dado que un certificado no alcanza un grupo válido, entonces aparece "sin grupo" con la razón ("faltan 3 alumnos", "turnos incompatibles") y puedo aprobarlo como excepción.
- Fuera de alcance: horario exacto, aulas.

**HU-3 · Confirmar grupos con los campus**
Como director de nivel profesional, quiero ver en qué grupos quedó mi campus y confirmarlos o rechazarlos para
comprometerme solo con lo que puedo sostener.
- Dado que la Líder aprobó la propuesta, cuando entro, veo mis grupos (certificado, campus compañeros, turno, mis alumnos) y confirmo o rechazo.
- Dado que rechazo, cuando envío, debo escribir un motivo; si el grupo sale de los márgenes, la Líder lo ve como cambio crítico.
- La Líder ve, por campus: confirmó, rechazó o falta.
- Fuera de alcance: inscripción de alumnos.

**HU-4 · Cargar la oferta desde Excel**
Como Líder de Operación Multicampus, quiero subir el Excel de oferta para abrir el periodo sin volver a teclearlo.
- Dado un Excel con las columnas esperadas, cuando lo subo, veo una vista previa y al confirmar se abre el periodo.
- Dado que falta una columna, cuando lo subo, veo cuál falta y no se carga nada.
- Fuera de alcance: carga por dirección nacional, conexión al sistema escolar.

**HU-5 · Recordatorios automáticos** *(riesgo de tiempo)*
Como Líder de Operación Multicampus, quiero que los campus pendientes reciban un correo automático antes del cierre
para no perseguirlos yo.
- Dado un campus sin captura o sin confirmar, cuando faltan N días (ajustable), recibe un correo con el enlace.
- Dado que un envío falla, la Líder ve qué campus no lo recibieron.
- Fuera de alcance: WhatsApp.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
