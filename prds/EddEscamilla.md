# PRD · Hoja de sesión (nombre provisional)

**Autor:** EddEscamilla · **Versión:** 1.0 · **Fecha:** 2026-12-10 · **Sesión:** 1

---

## 1. Problema

El líder de proyecto que presenta ante liderazgo pierde casi la mitad de la sesión porque liderazgo vuelve a discutir lo que ya estaba autorizado, en cada sesión de avances, hallazgos o autorización. Hoy lo resuelve con one pagers (solo en algunos proyectos) y una recapitulación lo más corta posible, y eso le cuesta 20 de 45 minutos de sesión, decisiones tomadas por presión de tiempo y hallazgos que no se alcanzan a presentar.

**Dueño del problema:** líder de proyecto del área de diseño que presenta ante el equipo de liderazgo; también los otros equipos agendados en la misma sesión.
**Evidencia:** sesión del piloto fase 1 (hace ~5 meses): 20 de 45 minutos en contexto ya autorizado; la fase 2 se autorizó porque se acabó el tiempo. Unas 5 sesiones así en 11 meses en este proyecto. Patrón observado en 5 años y comentado por personas de distintos puestos (por contar).

## 2. Usuario

**Primer usuario:** líder de proyecto que presenta ante liderazgo (yo).
**Momento del día:** antes de la sesión, cuando ya tiene lista la presentación y espera su espacio en la agenda.
**Qué sabe hacer:** maneja correo, Teams y herramientas de diseño; no programa.

## 3. Propuesta

La hoja de sesión permite que los asistentes reciban, antes de la sesión, lo ya autorizado del proyecto separado de lo que se va a discutir hoy, para que durante la sesión las dudas sean sobre los hallazgos, y las dudas del proceso previo se resuelvan con el líder en otro momento o por correo.

## 4. Alcance (máximo 3 funciones)

1. **Hacer la hoja** con tres partes: descripción del proyecto; momento en que se encuentra (con lo ya autorizado y su fecha); qué sigue (dónde se busca la participación de liderazgo y el contacto para dudas del proceso previo).
2. **Pedir que se envíe** a los invitados antes de la sesión.
3. **Imprimirla** para tenerla en papel durante la sesión.

## 5. Fuera de alcance (mínimo 3)

- No es un documento completo del proyecto.
- No resuelve todas las dudas de alguien que no sabe nada del proyecto.
- No gestiona reuniones: no agenda, no graba, no hace minutas. Solo da la información necesaria para un momento preciso.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Minutos de la sesión que se van en temas ya autorizados | 20 de 45 (piloto fase 1) | 5 o menos de 45 | Primera sesión con liderazgo en que se use la hoja (fecha por definir) |

## 7. Supuesto riesgoso

**Creemos que** si liderazgo tiene a la mano lo ya autorizado, deja de rediscutirlo y permite avanzar.
**Si es falso,** el problema no es de información sino de dinámicas entre áreas, y una hoja no lo resuelve.
**Lo sabríamos porque** al mostrar lo ya autorizado siguen cuestionando otros temas que ya no hacen diferencia en el avance del proyecto.

## 8. IA, regla o híbrido

**Decisión:** pendiente, se decide con `/ia-o-regla`.
**Por qué:** —

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| Liderazgo no abre el correo e ignora la hoja impresa en la sesión | adopción | Decirlo en voz alta al inicio: "lo previo ya se vio, lo relevante es lo último"; probarlo sin producto en la sesión de hallazgos de la fase 2 |
| La información del proyecto incluye datos internos o de personas que no deben ir al repositorio | datos | El repo solo guarda código y plantilla; para probar se usan datos de prueba inventados *(propuesto por el mentor)* |
| Que la hoja se vea bien en pantalla pero mal al imprimirla | técnico | Probar la impresión desde la primera versión *(propuesto por el mentor)* |

---

## Historias de usuario

**HU-1 · Llenar la hoja con lo ya autorizado**
Como líder de proyecto, quiero llenar la descripción, el momento del proyecto con lo ya autorizado y su fecha, y qué sigue, para que liderazgo vea qué está cerrado y qué se decide hoy.
- Dado que llené las tres partes, cuando reviso la hoja, entonces lo autorizado aparece separado de "qué sigue", cada punto con su fecha.
- Dado que dejé vacía una de las tres partes, cuando intento terminar la hoja, entonces se me avisa qué parte falta.
- Fuera de alcance: plantillas distintas por tipo de proyecto.

**HU-2 · Pedir el envío a los invitados**
Como líder de proyecto, quiero pedir que la hoja se envíe a los invitados antes de la sesión, para que lleguen sabiendo qué ya se autorizó.
- Dado que la hoja está completa, cuando pido el envío, entonces obtengo algo listo para mandar (enlace o texto) que el organizador puede reenviar.
- Dado que la hoja está incompleta, cuando pido el envío, entonces no se genera y se me dice qué falta.
- Fuera de alcance: enviar correos automáticamente o conectarse con Teams.

**HU-3 · Imprimir la hoja**
Como líder de proyecto, quiero imprimir la hoja en una sola página, para que cada asistente la tenga en papel durante la sesión.
- Dado que la hoja está completa, cuando la imprimo, entonces cabe en una página y se leen las tres partes.
- Dado que el contenido no cabe en una página, cuando la imprimo, entonces se me avisa antes de imprimir que debo recortar.
- Fuera de alcance: diseños o formatos distintos para imprimir.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.
