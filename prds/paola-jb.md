# Success Tracker · PRD 1.0
paola-jb · 17 de diciembre de 2026 · Sesión 1

## Problema y primera usuaria
En los cortes de las 7, 12 y 17 h, la responsable de Student Success cruza el tablero con la agenda, actualiza Excel y prepara contactos individuales. Con 83 estudiantes en tres grupos dedica 3–4 horas diarias. El próximo piloto superará los 300.

## Propuesta y alcance
En cada corte, Success Tracker muestra a quién contactar, por qué y qué acción preparar.

1. Importar Excel o CSV con identificador, grupo, avance, entregas, fechas y calificaciones. Cruzar con la agenda configurable.
2. Mostrar avance individual y grupal, rezago y riesgo académico por separado.
3. Preparar mensajes individuales y planes de recuperación para revisión de Student Success.

**Fuera de alcance.** Mensajes y artes grupales pasan a la segunda versión. Se propone excluir el envío automático, la conexión directa al tablero y las sanciones automáticas.

## Prueba del próximo piloto
| Indicador | 83 estudiantes | Más de 300 | Medición |
|---|---:|---:|---|
| Seguimiento individual | 3–4 h | ≤ 2 h | Sumar los tres cortes diarios, incluida la revisión |
| Satisfacción | 95 % | ≥ 95 % | Encuesta al cierre |
| Finalización | 90 % | ≥ 90 % | Al cierre |
| Recuperación entre quienes tuvieron rezago | 71 % | ≥ 71 % | Al cierre |

**Supuestos.** Automatizar ahorra tiempo y los borradores conservan la personalización. Replantear si se superan dos horas diarias o cualquier indicador queda debajo de su mínimo. Comparar con las mismas definiciones del piloto anterior. Medir aparte la comunicación grupal.

## Reglas y riesgos
Cada entrega admite un intento. Para certificarse se requieren las siete tareas, el examen y promedio ponderado ≥ 70/100. Actividades 1–5 pesan 6 % cada una, avance 25 %, reto final 35 % y examen 10 %. Una nota baja se puede compensar. El examen requiere siete entregas y ventana abierta. El corte intermedio revisa actividades 1–3 y avance. Sus consecuencias siguen pendientes.

**Propuesta técnica.** Usar reglas para fechas, conteos y notas. Probar plantillas editables antes de decidir si la redacción requiere IA.

**Riesgos y mitigación.** Validar columnas ante cambios del reporte. Mostrar la fecha del corte para detectar datos viejos. Usar datos ficticios en pruebas. Medir el tiempo de edición para detectar trabajo duplicado.

[Historias de usuario y primer encargo](../docs/prd/success-tracker-historias.md)
