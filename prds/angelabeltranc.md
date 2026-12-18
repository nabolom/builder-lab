# PRD · Pedidos Flex+

**Autor:** Angela · **Versión:** 1.1 · **Fecha:** 2026-12-11 · **Sesión:** 1

---

## 1. Problema

La Diseñadora Estratégica que coordina la Producción de Contenidos de Asíncrono pierde unos 15 días hábiles
y unas 4 persecuciones a Escuelas por piloto (3 certificados) porque pide la arquitectura a Escuelas y el contenido
(acceso al curso original en Canvas y archivos) a Fábrica por correo, Teams y WhatsApp, y lleva el control en su memoria, cada vez que prepara un piloto (6 al año). Hoy lo resuelve con
un correo con ~15 personas en copia y persecución por Teams y WhatsApp, y eso le cuesta unas 10 horas suyas por
piloto (~60 al año) y retrasa a Fábrica, Evaluación, Producción y el equipo de IA antes de una fecha de inicio que no se mueve.

**Dueño del problema:** Diseñadora Estratégica, coordinación de Producción de Contenidos (Innovación).
**Evidencia:** piloto del 11 nov al 3 dic 2026: 15 días hábiles y 4 persecuciones para 3 certificados. La dirección del proyecto Asíncrono pidió un proceso que agilice.

## 2. Usuario

**Primer usuario:** Diseñadora Estratégica, coordinación de Producción de Contenidos. También lo usan directores de Escuela y Fábrica.
**Momento del día:** el lunes en la mañana, para ver qué está pendiente y decidir si hay que actuar.
**Qué sabe hacer:** correo, Teams, Canvas y hojas de cálculo; no programa.

## 3. Propuesta

Pedidos Flex+ permite solicitar los insumos de un piloto y ver su progreso en un solo lugar, para que Escuelas vea
cada solicitud en menos de 1 día hábil y Fábrica sepa en qué va, sin perseguir a nadie por varios medios.

## 4. Alcance (máximo 3 funciones)

1. Solicitar los insumos de un certificado: la arquitectura a la Escuela y el contenido (acceso al curso original en Canvas y archivos) a Fábrica, por correo y con recordatorio si no abren la solicitud.
2. Ver el progreso de cada solicitud: estatus, si ya la vieron, días hábiles que quedan y persecuciones (a Escuela y a Fábrica, por separado).
3. Fábrica marca si se requiere actualizar arquitectura, contenido o los dos, con una nota. El producto no decide.

## 5. Fuera de alcance (mínimo 3)

- El Vo.Bo. de Escuelas y el aviso a Evaluación: son pasos subsecuentes.
- Saber cuál es la versión buena de la arquitectura.
- Conectarse a Teams, WhatsApp, SharePoint o Canvas: se usa solo correo y se guardan enlaces, no archivos.

## 6. Métrica de éxito

| Qué medimos | Hoy | Meta | Cuándo |
|---|---|---|---|
| Escuelas que abren la solicitud en menos de 1 día hábil, sin persecución | por medir | 2 de 3 | próximo piloto |
| Días hábiles para reunir los insumos del piloto | 15 | 10 | próximo piloto |
| Persecuciones a Escuelas por piloto | 4 | 0 | próximo piloto |
| Persecuciones a Fábrica por piloto (se cuentan aparte) | por medir | primera línea base | próximo piloto |

## 7. Supuesto riesgoso

**Creemos que** Escuelas y las demás áreas van a entrar, ver su solicitud y marcar avances sin que nadie las persiga.
**Si es falso,** el producto es otro canal más y el plan B (Excel compartido con juntas) gana.
**Lo sabríamos porque** solo 1 de 3 Escuelas (o ninguna) abre la solicitud en 4 días, o hay que perseguir 2 veces o más.

## 8. IA, regla o híbrido

**Decisión:** regla, en las tres funciones.
**Por qué:** todo sigue pasos fijos (capturar, guardar, mandar correos, contar días, registrar cuándo se vio, guardar una marca y una nota que lee una persona). Nada requiere interpretar texto.

**Pasos del conteo de días:** 1. Hoy no cuenta. 2. El día límite sí cuenta. 3. Sábado y domingo no cuentan.
Casos: lun 14 → vie 18 dic = 4 · jue 17 → mar 22 dic = 3 · mié 23 con límite mar 22 = −1 día.
Duda abierta: ¿los días festivos cuentan?

## 9. Riesgos

| Riesgo | Tipo | Mitigación |
|---|---|---|
| El envío automático de correos se complica | técnico | Plan B: copio el enlace y lo mando yo; el producto sigue midiendo |
| Se guardan nombre y correo de directores y correos institucionales | datos | Nunca en código ni commits; datos de prueba al construir; datos reales en lugar protegido (sesión 3) |
| El producto creció a 4 tipos de correo (solicitud a la Escuela, solicitud a Fábrica, recordatorios a las dos, aviso de arquitectura) | alcance | Recortar primero el aviso de arquitectura y después los recordatorios a Fábrica |
| Escuelas no entra al producto | adopción | Medir con el criterio de la sección 7 desde el primer piloto |

---

## Historias de usuario

**HU-1 · Recibir solicitudes claras**
Como director de Escuela, quiero recibir de manera oportuna y diferenciada las solicitudes del proyecto Asíncrono, para que no se me traspapelen y poder identificarlas y atenderlas rápido.
- Dado que creé una solicitud, elegí la Escuela (su director y correo están guardados) y si es urgente o normal, y marqué Arquitectura, cuando la guardo, entonces el director recibe un correo con asunto del proyecto Asíncrono, la marca de urgente o normal, los certificados pedidos y el enlace a la solicitud.
- Dado que marqué Contenido, cuando guardo, entonces Fábrica recibe un correo que pide el acceso al curso original en Canvas y los archivos del contenido, con el enlace a la solicitud.
- Dado que el correo no se puede enviar, cuando falla, entonces la solicitud queda guardada y veo "No se pudo enviar el correo", con un botón para reintentar y el enlace listo para copiar.
- Fuera de alcance: recordatorios (HU-2); dar el acceso a Canvas desde el producto.

**HU-2 · Recordatorio automático**
Como coordinadora de Producción de Contenidos, quiero que se envíe un recordatorio automático para no perseguir a nadie y usar mi tiempo en otra cosa.
- Dado que una solicitud lleva 1 día hábil sin que el destinatario (director o Fábrica) la abra, cuando se cumple ese día, entonces ese destinatario recibe un recordatorio y su contador de persecuciones sube en 1 (Escuela y Fábrica se cuentan por separado).
- Dado que el destinatario ya abrió la solicitud, cuando se cumple el día, entonces no se le manda recordatorio.
- Dado que ya se mandaron 2 recordatorios sin respuesta, cuando pasa otro día hábil, entonces no se manda un tercero automático; veo "Sin respuesta tras 2 recordatorios" y un botón "Mandar recordatorio" que, si lo aprieto, manda uno y suma 1 persecución.
- Dado que el recordatorio no se puede enviar, cuando falla, entonces veo el mismo aviso de la HU-1.
- Fuera de alcance: recordatorios por Teams o WhatsApp; cambiar el máximo de 2.

**HU-3 · Mi vista de progreso**
Como coordinadora de Producción de Contenidos, quiero entrar y ver rápidamente el estatus y la respuesta de mis solicitudes, para no perder tiempo buscando entre correos y mensajes ni contando el tiempo de espera, y para saber si debo detonar nuevas acciones.
- Dado que tengo solicitudes, cuando entro, entonces veo cada una con certificado, Escuela, urgente o normal, y por cada destinatario (Escuela y Fábrica): estatus (Enviada, Vista, Sin respuesta tras 2 recordatorios, Entregada), cuándo la vieron y persecuciones; además, días hábiles que quedan.
- Dado que una solicitud está sin respuesta tras 2 recordatorios o con días negativos, cuando entro, entonces aparece arriba y resaltada.
- Dado que una solicitud me llegó completa, cuando aprieto "Marcar como entregada" y pego el enlace a la carpeta, entonces cambia a "Entregada", deja de contar días y Fábrica ve el enlace.
- Dado que no tengo solicitudes, cuando entro, entonces veo "Aún no hay solicitudes" y un botón para crear la primera.
- Fuera de alcance: que la Escuela marque "Entregada"; filtros y búsqueda; exportar a Excel.

**HU-4 · Fábrica marca actualización**
Como persona de Fábrica, quiero ver el enlace a los archivos que compartió la Escuela y marcar si se requiere actualizar la arquitectura, el contenido o los dos, con una nota, para que la Escuela se entere a tiempo de que debe actualizar la arquitectura, sin que la coordinadora tenga que llevar y traer el aviso.
- Dado que una solicitud está "Entregada", cuando Fábrica entra, entonces ve el enlace y puede marcar arquitectura, contenido, los dos o ninguno, con una nota.
- Dado que marca "arquitectura" o "los dos", cuando guarda, entonces la Escuela recibe un correo con la nota y yo veo la marca en mi vista.
- Dado que marca solo "contenido", cuando guarda, entonces no se manda correo y yo veo la marca y la nota.
- Dado que marca que se requiere actualizar algo sin nota, cuando guarda, entonces ve "Escribe qué hay que actualizar" y no se guarda.
- Fuera de alcance: que el producto decida; abrir archivos dentro del producto; conectarse a SharePoint o Canvas.

---

## Primer encargo al agente (modo plan)

> Con base en HU-1, propón un plan en pasos: qué archivos crearías, qué comandos correrías
> y cómo comprobaríamos que funciona. No escribas código todavía.
