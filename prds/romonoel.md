# PRD · Portafolio FIT del alumno

**Autor:** romonoel · **Versión:** 1.0 · **Fecha:** 2026-12-11 · **Sesión:** 1

---

## 1. Problema

El alumno FIT que va a buscar empleo o a entrar a Estancia Empresarial no identifica ni sabe comunicar
sus competencias, experiencias y logros en su CV, cada vez que se prepara para aplicar a una vacante.
Hoy lo resuelve con videos de "cómo hacer tu CV", plantillas de Canva, revisión de amigos y, pocos,
una sesión con su coordinadora de éxito profesional o mentor. Eso le cuesta tiempo sin medir y,
sobre todo, agencia: acceso a más vacantes para elegir y a mejores salarios de egreso, una promesa del modelo FIT.

**Dueño del problema:** alumno del modelo FIT (1º a 8º semestre) en el momento de buscar empleo o prácticas.
**Evidencia:**
- Instrumento "Mi mapa FIT" (aplicado la semana del 30 nov): pocos alumnos marcaron "listo" en
  "Tengo un CV actualizado que cuenta logros y resultados, no solo puestos y funciones". Cifra por obtener.
- En el ejercicio de brechas de empleabilidad, los alumnos terminaban diciendo "no me acordaba que ya había hecho todo eso".
- Al menos 2 coordinadoras y 1 mentor han tenido que intervenir para mejorar cómo se comunican las competencias.
- Revisiones de CV con coordinadora de hasta 1 hora. Talleres de éxito profesional: generales, no personalizados.
- Focus groups (otro tema, informal): alumnos interesados en un servicio de "construye tu CV".

## 2. Usuario

**Primer usuario:** alumno FIT por entrar a Estancia Empresarial (grupo de prueba).
**Momento:** cuando identifica una vacante o rol al que quiere aplicar y necesita su CV.
**Qué sabe hacer:** usa Canva, plantillas y videos; no es usuario técnico.

## 3. Propuesta

Portafolio FIT permite al alumno elegir las competencias, experiencias y logros pertinentes para presentar
su CV adecuado a su vacante o rol objetivo, en una sesión individual y autónoma de menos de 1 hora,
sin gastar tiempo en buscar plantillas y videos guía.

## 4. Alcance (máximo 3 funciones)

1. **Ver y elegir:** el alumno ve su perfil FIT (datos de prueba) y elige qué mostrar para una vacante o rol objetivo.
2. **Escribir con guía:** preguntas guía para su "about me", con su propósito de vida como insumo.
3. **Descargar:** su CV en PDF, listo para imprimir o enviar.

## 5. Fuera de alcance (mínimo 3)

- No vamos a revisar vacantes para sugerir highlights automáticamente (versión 2).
- No vamos a generar el portafolio en PDF; solo el CV.
- No vamos a construir la vista para el socio formador.
- No vamos a conectar con el expediente real: solo datos de prueba.
- No vamos a medir el resultado real de postulaciones (versión 2).

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Cierre de la brecha en "del 1 al 10, ¿qué posibilidad tiene tu CV de conseguirte una entrevista para esta vacante?" (CV actual vs CV FIT) | Por medir | ≥ 60% de la brecha (ej.: de 4 a ≥ 7.6) | Prueba con alumnos, enero 2027 |
| % de alumnos que entran a Estancia y califican su portafolio como "seguro" | Por medir (posible fuente: Mi mapa FIT o CASE) | > 70% (provisional hasta tener línea base) | Por definir |

## 7. Supuesto riesgoso

**Creemos que** ver sus competencias y logros, conectados a una vacante real, hace que el alumno se sienta
más seguro de su CV, y más que con una plantilla institucional con guías.
**Si es falso,** da igual construir un producto o hacer plantillas: el producto no se justifica.
**Lo sabríamos porque** el cierre de brecha es menor a 50%. Entre 50% y 60% es zona gris: se revisa antes de seguir.

## 8. IA, regla o híbrido

**Decisión:** por decidir en `/ia-o-regla` (sesión 2).
**Candidatas:** preguntas guía y redacción del "about me". Insumo: los criterios por escuela y carrera que ya aplican los mentores.

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| Pantalla poco atractiva o muy cargada | Técnico | Pocos elementos por pantalla; probar con 2 o 3 personas de DIT antes que con alumnos |
| Alumnos de vacaciones en invierno: no se les puede preguntar | Datos | Usar resultados de Mi mapa FIT y CASE como línea base provisional |
| No conseguir alumnos para la prueba | Adopción | Pedir a una coordinadora de éxito profesional que convoque a alumnos por entrar a Estancia; agendar antes de vacaciones |

## 10. Lo que todavía no sabemos

| Dato que falta | Dónde buscarlo |
|---|---|
| Reparto de "Mi mapa FIT" en la frase del CV (posible línea base) | Resultados del instrumento, aplicado la semana del 30 nov |
| Tiempo que tarda un alumno en armar su CV y cada cuánto lo rehace | Preguntar en la prueba con alumnos |
| Nombre de la herramienta de CV de educación remota y por qué cuesta usarla | Área de educación remota |
| Si se puede agregar una pregunta de seguridad del CV a la encuesta CASE | Área responsable de la encuesta CASE |
| Criterios por escuela y carrera que ya aplican los mentores (ej.: foto sí o no) | Coordinadoras y mentores de éxito profesional |
| Horas de coordinadoras dedicadas a revisar CVs por semestre | Área de éxito profesional |

---

## Historias de usuario

**HU-1 · Ver y elegir mi perfil para una vacante**
Como alumno FIT que va a aplicar a una vacante, quiero ver mis competencias, experiencias y logros en un solo
lugar y elegir cuáles mostrar, para presentar un CV adecuado a esa vacante.
- Dado un alumno de prueba con su perfil FIT, cuando escribe la vacante o rol objetivo, entonces ve su perfil completo y puede marcar o desmarcar cada elemento.
- Dado un alumno sin elementos marcados, cuando intenta avanzar, entonces ve "Elige al menos un logro o competencia para tu CV".
- Fuera de alcance: sugerencias automáticas según la vacante.

**HU-2 · Escribir mi "about me" con guía**
Como alumno FIT, quiero responder preguntas guía que usen mi propósito de vida, para escribir un "about me"
que me represente sin buscar videos ni ejemplos.
- Dado un alumno con su propósito de vida cargado, cuando abre esta sección, entonces ve su propósito como referencia y 3 a 5 preguntas guía.
- Dado un alumno que deja una pregunta vacía, cuando intenta continuar, entonces ve cuál falta y puede saltarla de forma explícita.
- Fuera de alcance: redacción automática del texto (se decide en `/ia-o-regla`).

**HU-3 · Descargar mi CV**
Como alumno FIT, quiero descargar mi CV en PDF, para enviarlo o imprimirlo el mismo día.
- Dado un alumno que terminó HU-1 y HU-2, cuando presiona "Descargar CV", entonces obtiene un PDF de una página con lo que eligió y su "about me".
- Dado un error al generar el PDF, cuando presiona "Descargar CV", entonces ve "No pudimos generar tu CV, intenta de nuevo" y no pierde lo que ya llenó.
- Fuera de alcance: portafolio en PDF y diseños por carrera.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía. Yo lo apruebo o lo corrijo.
