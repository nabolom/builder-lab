# Retos · Sesión 1 · Del problema al PRD

**Capas del ciclo:** 1 · Descubrir
**Entregable de la sesión:** PRD de una página con dueño y evidencia + repo privado + 3 commits y un pull request

> Cada reto dura 15–30 minutos, practica **una** habilidad y deja evidencia verificable.
> El mentor elige el primero no completado que corresponda al nivel: `[a]` nunca abrió la terminal,
> `[b]` la abrió alguna vez, `[c]` la usa de vez en cuando.

---

## Bloque A · Terminal (los primeros pasos)

### R1 · ¿Dónde estoy? `[a]`
**Practicas:** moverte por carpetas sin miedo.
1. Escribe `pwd` y lee la ruta completa en voz alta.
2. Escribe `ls` y di qué ves.
3. Entra a la carpeta del repo con `cd`.
4. Escribe `pwd` otra vez y comprueba que cambió.

**Evidencia:** la salida de `pwd` antes y después.
**Si te atoras:** si `cd` dice "No such file or directory", estás escribiendo mal el nombre; usa Tab para autocompletar.

### R2 · Crear, mirar y borrar un archivo `[a]`
**Practicas:** que la terminal no muerde.
1. Crea un archivo: `touch prueba.txt` (Windows PowerShell: `New-Item prueba.txt`).
2. Compruébalo con `ls`.
3. Mira su contenido: `cat prueba.txt` (no tiene nada, y eso está bien).
4. Bórralo: `rm prueba.txt` (Windows: `Remove-Item prueba.txt`).
5. Compruébalo con `ls`.

**Evidencia:** la salida de `ls` antes y después.
**Aprendes:** `rm` no tiene papelera. Por eso el repo tiene Git.

### R3 · Leer un error sin entrar en pánico `[b]`
**Practicas:** diagnosticar en vez de adivinar.
1. Escribe `git comit` (a propósito, mal escrito).
2. Lee el error completo.
3. Copia el mensaje y pégalo en el mentor.
4. Corrige y corre el comando bien.

**Evidencia:** el error original y el comando corregido.

---

## Bloque B · Git (el corazón de la sesión 1)

### R4 · Tu primer commit `[a]`
**Practicas:** guardar una foto de tu trabajo.
1. Crea un archivo `notas/problemas.md` con los tres problemas reales que trajiste del pre-work.
2. `git status` — mira que aparece como "untracked" (sin seguimiento).
3. `git add notas/problemas.md`
4. `git status` otra vez — ahora está "staged" (preparado).
5. `git commit -m "docs: mis tres problemas reales"`
6. `git log --oneline -1`

**Evidencia:** `git log --oneline -1` y el `git status` final ("working tree clean").
**Ojo:** estos commits se quedan en tu laptop. No hagas `git push` a `main`; en R8 publicas en una rama.
**Aprendes:** `add` elige qué guardar, `commit` lo guarda con un mensaje.

### R5 · Un cambio, un commit `[b]`
**Practicas:** commits pequeños y con intención.
1. Agrega a `notas/problemas.md` cuánto cuesta el problema 1 (horas, errores o dinero).
2. Commit: `git commit -am "docs: agrego el costo del problema 1"`
   (o `git add .` y luego `commit`).
3. Cambia el título del problema 2 y haz otro commit.
4. Revisa: `git log --oneline -3`.

**Evidencia:** los tres commits, con mensajes que se entienden sin abrir el archivo.
**Regla del programa:** el mensaje dice **qué** y **por qué**, no "cambios" ni "update".

### R6 · Ver qué cambió antes de guardar `[b]`
**Practicas:** leer un diff.
1. Abre `notas/problemas.md` y cambia una palabra.
2. `git diff` — identifica la línea roja (lo que quitas) y la verde (lo que pones).
3. Explica en una frase qué cambió.

**Evidencia:** el diff y tu explicación.
**Aprendes:** el diff es la diferencia entre lo guardado y lo que tienes ahora.

### R7 · Una rama para experimentar `[b]`
**Practicas:** trabajar sin miedo a romper.
1. `git switch -c rama/<tu-nombre>` (o `git checkout -b`).
2. `git branch` — verás la rama nueva marcada con `*`.
3. Agrega una línea al archivo y haz un commit.
4. Vuelve: `git switch main`. El archivo **no** tiene ese cambio.
5. Regresa: `git switch rama/<tu-nombre>`. El cambio reaparece.

**Evidencia:** la salida de `git branch` y la explicación de por qué el cambio desaparece y reaparece.
**Analogía:** una rama es una copia paralela del cuaderno; `main` es el cuaderno oficial.

### R8 · Publicar y abrir tu primer pull request `[c]`
**Practicas:** el flujo completo del programa.
1. `git push -u origin rama/<tu-nombre>`
2. `gh pr create --title "docs: ideas de <nombre>" --body "Qué: mis tres problemas y el elegido. Por qué: ..."`
3. Abre el enlace que devuelve y lee tu propio PR.
4. Léelo en voz alta a la persona de al lado.

**Evidencia:** el número de PR y el enlace.
**Aprendes:** el push sube; el PR pide permiso para integrar.

---

## Bloque C · Producto

### R9 · Problematizar sin el mentor `[b]`
**Practicas:** hacerte las preguntas difíciles solo.
1. Toma el problema que elegiste en la sesión.
2. Escribe la respuesta a: "¿cuándo fue la última vez que esto le pasó a alguien real?"
3. Si no tienes una fecha, tienes una suposición, no un problema. Anótalo.
4. Hazle la pregunta a una persona del equipo (5 minutos, sin presentación).

**Evidencia:** la fecha o el nombre de la persona con la que hablaste, y qué te dijo.
**Aprendes:** una entrevista de cinco minutos vale más que una tarde de lluvia de ideas.

### R10 · Reducir el alcance a la mitad `[b]`
**Practicas:** elegir qué no construir.
1. Toma tu PRD.
2. Marca la función que más te gustaría construir pero que no es indispensable.
3. Muévela a "fuera de alcance".
4. Ajusta la métrica para que siga midiendo algo con el alcance reducido.

**Evidencia:** el PRD actualizado y el commit que lo respalda.
**Aprendes:** el alcance se recorta por riesgo, no por gusto.

### R11 · El encargo en modo plan `[c]`
**Practicas:** dirigir al agente en vez de obedecerle.
1. Abre el mentor y pide el plan de la HU-1 (ver el final de `plantillas/prd-una-pagina.md`).
2. Lee el plan y marca qué pasos no entiendes.
3. Pide que te explique solo esos.
4. Aprueba o corrige el plan. **No pidas el código todavía.**

**Evidencia:** el plan aprobado y una frase explicando qué cambiarías.

### R12 · ¿IA, regla o híbrido? `[b]`
**Practicas:** decidir con criterio qué parte de tu producto necesita un modelo.
1. Escribe en tu PRD la tarea principal de tu producto.
2. Responde: ¿sigue un procedimiento fijo que se puede escribir como pasos? Si sí, es **regla**.
3. ¿Necesita entender texto, imágenes o lenguaje abierto? Si sí, es **IA**.
4. ¿Necesita las dos cosas? Escribe qué parte propone la IA y qué parte valida la regla.
5. Pega el PRD en el mentor con `/ia-o-regla` y pide que te haga las preguntas que faltan.

**Evidencia:** la frase del PRD que dice qué es IA, qué es regla y por qué.
**Aprendes:** la IA no es el default. Muchas tareas se resuelven con diez líneas de código.

---

## Orden sugerido para un nivel inicial

`R1 → R2 → R3 → R4 → R6 → R9 → R12 → R5 → R7 → R11 → R8 → R10`

Las ramas y el PR (R7, R8) se ven en vivo en la sesión 1; en práctica se repiten hasta que salgan sin mirar la guía.
