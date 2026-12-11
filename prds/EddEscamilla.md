# PRD · Banco de pruebas del recomendador de carreras (nombre provisional)

**Autor:** EddEscamilla · **Versión:** 2.0 · **Fecha:** 2026-12-11 · **Sesión:** 1 (rehecho)

> La versión 1.0 (Hoja de sesión, 2026-12-10) se descartó: no era mi problema real de trabajo. Queda en el historial de Git (commit d3445a9).

---

## 1. Problema

Los estudiantes de preparatoria del taller de propósito de vida no se identifican con las carreras que les recomienda la web app al final del taller, porque las preguntas no exploran a fondo sus gustos e intereses y el documento de carreras tiene pocas opciones y se repiten. En el piloto 2026, 47 de 96 no se identificaron y solo 7 de 96 se identificaron mucho. Hoy lo cubre el acompañamiento de docentes y líderes de generación, pero 45 de 96 dicen haber tenido poco o ningún acompañamiento.

**Dueño del problema:** diseñador líder del proyecto del taller de propósito de vida (área de diseño); lo sufren los estudiantes de preparatoria del taller.
**Evidencia:** encuesta anónima del piloto (96 respuestas): 7 "me identifiqué mucho", 39 "algunas sí conectaron", 35 "no reflejaron del todo mis intereses", 12 "no me identifiqué", 3 "no consulté". Mejoras que más piden (agrupación aproximada): preguntas más a fondo sobre gustos (~10), más opciones y menos repetitivas (~9), explicación de las carreras (~8).
**Por qué importa:** conectar propósito de vida y orientación vocacional es el objetivo del taller y una prioridad de la universidad.

## 2. Usuario

**Primer usuario:** diseñador líder del proyecto (yo).
**Momento del día:** entre diciembre 2026 y enero 2027, mientras preparo la propuesta de cambios para la aplicación de agosto 2027.
**Qué sabe hacer:** diseño y herramientas de diseño; puede cambiar las preguntas y el documento de carreras; no programa.

## 3. Propuesta

El banco de pruebas me permite mejorar las preguntas que alimentan a la IA y el documento de carreras, probándolos con perfiles inventados para ver qué carreras salen a cada uno, y así saber antes de agosto si las recomendaciones son variadas y tienen sentido.

**Para qué, de fondo:** ayudar a los estudiantes a conectar su propósito de vida con su vocación profesional.

## 4. Alcance (máximo 3 funciones)

1. **Probar con perfiles inventados:** crear de 5 a 10 estudiantes ficticios muy distintos y correrlos con las preguntas y el documento, en la versión actual y en la nueva.
2. **Comparar resultados:** ver lado a lado si con la versión nueva salen carreras más variadas, de más ramas y con sentido para cada perfil.
3. **Rediseñar la pantalla de resultados:** cómo se ven y qué dicen las fichas de recomendación.

## 5. Fuera de alcance (mínimo 3)

- No vamos a agregar información de universidades.
- No vamos a usar datos reales de estudiantes: solo perfiles inventados.
- No vamos a resolver el acompañamiento de docentes y líderes de generación.
- No vamos a rediseñar el resto de la app (preguntas en pantalla, navegación, velocidad): solo la pantalla de resultados.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Perfiles inventados (de 10) que reciben carreras de ramas distintas entre sí | Por medir con la versión actual | Por definir después de la primera medición | Enero 2027 |
| % de estudiantes que no se identifican con sus recomendaciones | 49 % (47 de 96) | 30 % o menos | Encuesta de la aplicación de agosto 2027 |

## 7. Supuesto riesgoso

**Creemos que** la falla está en las preguntas y en el documento de carreras.
**Si es falso,** la falla está en otra parte (acompañamiento, la materia, la propia app) y cambiar preguntas y documento no mueve el número.
**Lo sabríamos porque** con los perfiles inventados las recomendaciones actuales ya salen variadas, o porque en agosto el % que no se identifica no baja.

**Riesgo de medición:** en agosto también se quita la IA de la redacción del propósito de vida; si el número mejora, no sabremos del todo cuál de los dos cambios lo causó.

## 8. IA, regla o híbrido

**Decisión (2026-12-11):** IA para recomendar; regla para comparar y para mostrar.
**Por qué:** pasar del propósito de vida (lenguaje libre) a carreras requiere entender lo que el estudiante quiso decir; ninguna lista fija cubre todas las formas de escribirlo. Elijo IA sola porque explica el porqué de cada recomendación.

**Qué hace la IA:** recomendar carreras del documento a partir de las respuestas y el propósito de vida del perfil, y explicar para cada una por qué se recomienda.
**Qué recibe:** respuestas del perfil inventado (gustos, habilidades, intereses), su propósito de vida y el documento de carreras.
**Qué devuelve:** carreras recomendadas, cada una con su explicación.
**Prompt de sistema (v1):**
> Eres un orientador vocacional para estudiantes de preparatoria. Lee el propósito de vida del estudiante y sus gustos, habilidades e intereses, y recomienda 3 carreras que estén en el documento de carreras. Cada recomendación debe conectar su propósito con al menos uno de sus gustos, y debes explicar esa conexión en una o dos frases sencillas. Si ninguna carrera del documento conecta las dos cosas, no inventes una: escribe "No encontré una carrera que conecte tu propósito con tus gustos; platícalo con tu líder de generación".

**Qué ve el usuario si el modelo falla** (no responde, tarda demasiado o el servicio está caído): el mensaje "Por ahora no puedo encontrar una recomendación, intentemos de nuevo de otra forma" y un botón **Intentar de nuevo**. No se ofrece ayuda de IA para redactar el propósito (se quita en agosto).

**Comparar (regla):** contar por perfil cuántas ramas distintas aparecen en cada versión.
**Mostrar (regla):** pintar cada recomendación como ficha con nombre y explicación; si no hay recomendaciones, mostrar un mensaje claro.

**Caso que motivó la decisión (perfil anónimo, sin datos reales):** propósito sobre educación en zonas rurales; un gusto por la aviación en otra parte de sus respuestas; la IA recomendó solo carreras de aviación y salud. Los gustos pesaron más que el propósito.
**Alternativa considerada:** híbrido (una regla rechaza recomendaciones que no expliquen su conexión con el propósito y con un gusto, o que no estén en el documento). Se descartó por ahora; se revisa si en el banco de pruebas aparecen recomendaciones que ignoran el propósito.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| La propuesta no se aprueba para agosto | adopción | Presentarla con la comparación entre versión actual y nueva, no solo con una opinión |
| Los perfiles inventados no se parecen a estudiantes reales | datos | Basarlos en los patrones de la encuesta anónima (gustos, intereses, lo que más influye) *(propuesto por el mentor)* |
| No se puede correr la IA del recomendador fuera de la app para probar | técnico | Averiguar en la sesión 2 cómo se llama hoy a la IA; si no se puede, reproducir la llamada con las mismas instrucciones *(propuesto por el mentor)* |
| El documento interno de carreras no puede ir al repositorio | datos | Confirmar con el área; si no, usar una versión de prueba con carreras de ejemplo *(propuesto por el mentor)* |

---

## Historias de usuario

**HU-1 · Correr un perfil inventado**
Como diseñador del proyecto, quiero capturar un perfil inventado (respuestas y propósito de vida) y ver qué carreras le recomienda la versión actual, para medir cómo se comporta el recomendador sin usar datos de estudiantes.
- Dado un perfil inventado completo, cuando lo corro, entonces veo la lista de carreras recomendadas para ese perfil.
- Dado un perfil al que le faltan respuestas, cuando intento correrlo, entonces se me dice qué falta y no se corre.
- Fuera de alcance: cargar respuestas reales de estudiantes.

**HU-2 · Comparar versión actual y nueva**
Como diseñador del proyecto, quiero correr los mismos perfiles con la versión actual y con mi versión nueva de preguntas y documento, y verlas lado a lado, para tener evidencia de si la nueva da carreras más variadas.
- Dado que corrí los perfiles con las dos versiones, cuando abro la comparación, entonces veo por perfil las carreras de cada versión y cuántas ramas distintas aparecen.
- Dado que un perfil solo se corrió en una versión, cuando abro la comparación, entonces se marca como incompleto en lugar de compararlo.
- Fuera de alcance: medir la opinión de estudiantes reales.

**HU-3 · Pantalla de resultados rediseñada**
Como diseñador del proyecto, quiero ver las recomendaciones de un perfil en una pantalla de resultados rediseñada, para probar cómo recibiría el estudiante sus fichas de carrera.
- Dado un perfil con recomendaciones, cuando abro su pantalla de resultados, entonces cada carrera aparece en una ficha con su nombre y por qué se le recomienda.
- Dado un perfil sin recomendaciones, cuando abro su pantalla de resultados, entonces veo un mensaje claro en lugar de una pantalla vacía.
- Fuera de alcance: información de universidades y el resto de la app.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.
