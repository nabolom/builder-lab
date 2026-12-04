# PRD · Turno de palabra Multicampus

**Autor:** ChrisCardenas1 · **Versión:** 1.0 · **Fecha:** 2026-12-04 · **Sesión:** 1

---

## 1. Problema

Los alumnos de las clases Multicampus pierden la oportunidad de participar a tiempo porque, para pedir
la palabra al docente en línea, dependen de que el Teaching Assistant se levante a levantar la mano en
Teams, o de una paleta que no deja claro quién la levantó ni en qué orden. Pasa cada vez que el docente
hace una pregunta, con hasta 4 campus conectados a la vez. Les cuesta dudas que se quedan sin resolver
o que resuelven con una IA en el celular, y contribuye a un NPS de -60.

**Dueño del problema:** alumnos de Multicampus (también lo viven el Teaching Assistant y el docente en línea).
**Evidencia:** comentarios de Teaching Assistants, encuestas y sesiones de cocreación con alumnos
(la más reciente, 2026-12-02). El problema se repite desde el piloto 1; hoy se corre el piloto 4.

## 2. Usuario

**Primer usuario:** alumno de una clase Multicampus, en el salón de su campus.
**Momento del día:** durante la clase en vivo, cuando el docente hace una pregunta o le surge una duda.
**Qué sabe hacer:** usa el celular con soltura; conoce las preguntas en los en vivo de Instagram y YouTube.
**Por qué primero:** si el alumno no siente la clase interactiva, no ve valor en asistir al espacio físico
y el modelo Multicampus se cae.

**Segundo usuario (indispensable):** docente en línea, que recibe las solicitudes y da la palabra.

## 3. Propuesta

La app permite que el alumno pida la palabra en segundos, sin el TA.

## 4. Alcance (máximo 3 funciones)

1. Pedir la palabra, con la opción de escribir la pregunta en una línea (alumno).
2. Ver la fila en orden (docente).
3. Dar la palabra (docente).

## 5. Fuera de alcance

- Conectarse a Teams.
- Interacción entre alumnos de distintos campus (siguiente problema para `/problematiza`).
- Reacciones.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Alumnos que piden la palabra desde el celular en una clase muestra | Por medir | Al menos 5 | Piloto 5, febrero 2027 |
| Solicitudes que el docente atiende desde la pantalla, en orden, sin el TA | Por medir | Al menos 5 de cada 10 | Piloto 5, febrero 2027 |

## 7. Supuesto riesgoso

**Creemos que** los alumnos pedirán la palabra desde el celular en lugar de usar la paleta o el TA,
y que el docente mirará una pantalla extra y dará la palabra desde ahí.
**Si es falso,** la app no aporta nada sobre la paleta y el TA, y hay que cambiar el enfoque.
**Lo sabríamos porque** en 2 clases muestra menos de 3 alumnos la usan, o el docente da la palabra
desde la pantalla en menos de 5 de cada 10 solicitudes.

## 8. IA, regla o híbrido

**Decisión:** regla.
**Por qué:** pedir, ordenar y dar la palabra siguen pasos fijos; nada requiere entender lenguaje.

**Pasos:**
1. El alumno toca "Pedir la palabra" (con texto opcional).
2. La solicitud entra a la fila con su hora.
3. El docente ve la fila ordenada de la más antigua a la más reciente.
4. El docente da la palabra y la solicitud sale de la fila.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| Que falle y la interacción se sienta más complicada | Técnico | Clase de ensayo con el TA presente antes de la clase muestra; si falla, se sigue como hoy |
| Exposición de nombre y matrícula de los alumnos | Datos | Mostrar solo nombre de pila y campus; datos de prueba en el repositorio; permisos en la sesión 3 |
| Que sea compleja o difícil de instalar | Adopción | Sin instalación: un QR en el salón abre una página con un solo botón |
| Que el docente no mire la pantalla | Adopción | Entrevistar a 2 o 3 docentes antes del piloto 5 |
| Línea base sin medir | Datos | Medir en una clase actual cuántas solicitudes hay y cuánto tardan |

---

## Historias de usuario

**HU-1 · El docente ve la fila en orden**
Como docente en línea, quiero ver en una pantalla quién pidió la palabra y en qué orden, para dar la palabra sin depender del TA.
- Dado que tres alumnos de distintos campus pidieron la palabra, cuando el docente abre la fila, entonces los ve ordenados del más antiguo al más reciente, con nombre de pila, campus y su pregunta si la escribieron.
- Dado que nadie ha pedido la palabra, cuando el docente abre la fila, entonces ve el mensaje "Nadie ha pedido la palabra todavía".
- Fuera de alcance: notificaciones dentro de Teams.

**HU-2 · El alumno pide la palabra**
Como alumno en un salón Multicampus, quiero pedir la palabra desde mi celular en segundos para participar sin pedírselo al TA.
- Dado que el alumno escaneó el QR del salón, cuando toca "Pedir la palabra" (con o sin escribir una línea), entonces ve "Estás en la fila" y su solicitud aparece en la pantalla del docente.
- Dado que el alumno ya está en la fila, cuando vuelve a tocar el botón, entonces ve "Ya estás en la fila" y no se duplica.
- Fuera de alcance: chat entre alumnos y reacciones.

**HU-3 · El docente da la palabra**
Como docente en línea, quiero marcar a quién le di la palabra para que la fila avance sola y no pierda el orden.
- Dado que hay alumnos en la fila, cuando el docente toca "Dar la palabra" en el primero, entonces ese alumno ve "Tienes la palabra" y sale de la fila.
- Dado que se perdió la conexión, cuando el docente toca "Dar la palabra", entonces ve "No se pudo actualizar, intenta de nuevo" y la fila no cambia.
- Fuera de alcance: abrir el micrófono de Teams automáticamente.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.
