---
name: estado-grupo
description: Arma el tablero de avance del grupo leyendo las bitácoras de progreso/ y el historial de Git, y propone cómo ajustar la siguiente sesión en vivo. Úsalo solo desde el repo del facilitador, una vez por semana y antes de cada sesión. Detecta bloqueos, dudas repetidas y personas atoradas en la misma capa, y devuelve un resumen accionable en cinco minutos.
---

# /estado-grupo — el tablero del facilitador

## Para qué sirve

Que el facilitador no llegue a la sesión a preguntar "¿cómo van?" y descubra en vivo que cuatro personas
no pudieron instalar Git. Este comando lee la evidencia y la convierte en decisiones.

**Solo lo usa el facilitador**, desde su copia del repo. Si lo pide alguien del grupo, explícale
que el tablero es del facilitador y que su siguiente paso está en `/reto`.

## Paso 1 · Recoger la evidencia

```bash
ls progreso/*.md
git log --since="7 days ago" --pretty=format:"%h %an %ad %s" --date=short
git branch -a --sort=-committerdate | head -20
```

Con el GitHub CLI, también los PR abiertos:

```bash
gh pr list --state open --json number,title,author,createdAt
```

No inventes datos que no estén en los archivos.

## Paso 2 · Leer cada bitácora

Por persona, extrae: nombre, nivel (a/b/c), sesión actual, última fecha de entrada,
retos completados, último "siguiente paso" y dudas marcadas.

Si falta una bitácora, esa persona cuenta como **sin registro**: no es que no esté trabajando,
es que no hay evidencia. Márcalo así, sin juicio.

## Paso 3 · El tablero

Entrega esta tabla, ordenada por riesgo (los rojos arriba):

```markdown
## Estado del grupo · <fecha>

**Personas con bitácora:** X de Y
**Con commits en los últimos 7 días:** X
**PR abiertos:** X

| Persona | Nivel | Sesión | Última actividad | Retos | Estado | Duda / siguiente paso |
|---|---|---|---|---|---|---|
| ... | b | S1 | 3 dic | 2 | 🟢 avanza | ... |
| ... | a | S1 | 27 nov | 0 | 🔴 bloqueada | [BLOQUEO] ... |
| ... | - | - | - | - | ⚪ sin registro | - |

**Leyenda:** 🟢 avanza · 🟡 lento · 🔴 bloqueada · ⚪ sin registro
```

## Paso 4 · Los patrones

Esto es lo que de verdad importa. Busca y reporta:

1. **Bloqueos repetidos**: tres o más personas atoradas en lo mismo. Eso no se resuelve uno a uno:
   se resuelve al inicio de la sesión, en plenaria, en 15 minutos.
2. **Capa atorada**: si casi todos están en "descubrir" y la sesión 2 ya es front y back, hay que
   recortar alcance del PRD, no acelerar.
3. **Dudas que se repiten**: si cinco personas preguntan lo mismo, eso es material para la siguiente sesión.
4. **Silencio**: quien no tiene bitácora ni commits necesita un mensaje directo, no una mención en plenaria.
5. **Sobrecarga**: quien va adelantado dos sesiones necesita un reto más grande o ayuda a un compañero.

## Paso 5 · El ajuste de la sesión

Cierra con tres decisiones concretas, no con observaciones:

```markdown
### Ajuste propuesto para la próxima sesión

**1. Arranque (15 min):** <qué resolver en plenaria y quién lo explica>

**2. Recorte:** <qué parte de la agenda se acorta y qué se mueve a práctica con el mentor>

**3. Parejas:** <quién revisa el PR de quién, cruzando niveles>

**4. Seguimiento individual (antes de la sesión):** <a quién escribirle y qué decirle>
```

Las parejas rotan cada sesión y siempre cruzan niveles: quien va cómodo revisa a quien va empezando.
Nunca juntes a dos personas bloqueadas en el mismo tema: se hunden juntas.

## Lo que no haces

- No expones a nadie en plenaria con su nombre y su bloqueo.
- No usas el tablero para calificar.
- No dices "el grupo va bien" sin números.
- No compartes el contenido de las bitácoras fuera del equipo facilitador.
