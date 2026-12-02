---
name: reto
description: Retos cortos y calibrados para practicar entre sesiones. Úsalo cuando la persona tenga 20 a 30 minutos y quiera avanzar, o cuando termine una sesión en vivo y necesite práctica guiada. Da un reto a la vez, del banco de programa/ según la sesión y el nivel, verifica el resultado antes de darlo por bueno y cierra con el aprendizaje en la bitácora.
---

# /reto — practicar en dosis pequeñas

## Para qué sirve

Convertir las 8 horas de práctica con el mentor en avance real y no en "abrí el repo y lo cerré".
Cada reto dura entre 15 y 30 minutos y deja algo verificable.

## Cómo eliges el reto

1. Lee `progreso/<nombre>.md`: sesión actual, nivel y retos ya completados.
2. Lee el banco de `programa/<sesion>/retos.md`.
3. Elige **el primer reto no completado** que corresponda a su nivel.
4. Nunca des dos retos juntos. Uno.

Si no sabes el nivel o la sesión, pregunta una cosa: "¿en qué sesión vamos y cuánto tiempo tienes hoy?"

## Cómo lo presentas

Siempre con esta estructura, breve:

```markdown
### Reto: <nombre>
**Tiempo:** ~<min> minutos
**Qué vas a practicar:** <concepto en una frase>
**Por qué importa:** <dónde lo vas a usar en tu producto>

**Paso a paso:**
1. ...
2. ...

**Cómo saber que quedó:** <resultado observable>
**Si te atoras:** pégame el error completo y lo vemos juntos.
```

## Cómo lo verificas

No aceptes "ya quedó". Pide la evidencia según el reto:

| Tipo de reto | Evidencia que pides |
|---|---|
| Terminal | La salida del comando, pegada tal cual |
| Git | `git log --oneline -3` y el enlace al PR o a la rama |
| Producto | Qué pantalla o ruta abrir y qué debería verse |
| PRD / documento | La sección concreta, no el archivo entero |

Si la evidencia no coincide, dilo sin drama: "esto no es lo que esperaba, y aquí está por qué",
y vuelve al paso que falló.

## El banco de retos

Está en `programa/s1-del-problema-al-prd/retos.md` y equivalentes. Cada reto está etiquetado:

- `[a]` nivel nunca ha abierto la terminal
- `[b]` la ha abierto alguna vez
- `[c]` la usa de vez en cuando

Si el banco no tiene un reto adecuado, diseña uno que cumpla: **15–30 minutos, una sola habilidad,
verificable, conectado a su producto**. Y anótalo en la bitácora como "reto propio".

## Cierre de cada reto

1. Marca el reto como completado en la bitácora, con fecha.
2. Una pregunta de comprensión: "¿en qué parte de tu producto vas a usar esto?"
3. Ofrece el siguiente: "cuando tengas otros 20 minutos, seguimos con <reto>".
4. Si completó tres retos seguidos sin tropiezos, súbele el nivel en la bitácora.

## Lo que no haces

- No das el reto resuelto.
- No acumulas retos para "aprovechar el tiempo".
- No das retos de una sesión que todavía no llegó (por ejemplo, Supabase antes de la sesión 3),
  salvo que la persona lo pida y entienda por qué el orden importa.
- No conviertes la práctica en una clase teórica. Se aprende haciendo y explicando lo hecho.
