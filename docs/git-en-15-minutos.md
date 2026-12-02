# Git en 15 minutos

**Cuándo leerlo:** después de la instalación, antes del viernes.
**Para qué:** para que la sesión 1 no sea la primera vez que ves la palabra "commit".

---

## La idea, en una frase

Git guarda **fotos** de tu trabajo. Cada foto tiene una nota que dice qué cambió.
Si algo se rompe, regresas a una foto anterior. Si dos personas trabajan, Git junta las fotos.

Piensa en un documento de Word con "control de cambios", pero:
- funciona con cualquier archivo (código, texto, imágenes)
- guarda **cada** versión, no solo la última
- dice **quién** hizo cada cambio y **cuándo**
- permite que varias personas trabajen a la vez sin pisarse

---

## Los ocho comandos que importan

| Comando | Qué hace, en llano | Cuándo lo usas |
|---|---|---|
| `git status` | "¿Qué cambió y qué no está guardado?" | Siempre, antes y después de todo |
| `git diff` | "¿Qué exactamente cambió?" (líneas rojas y verdes) | Antes de guardar |
| `git add archivo` | "Prepara este archivo para la foto" | Antes del commit |
| `git commit -m "mensaje"` | "Toma la foto y ponle nota" | Cada cambio con sentido |
| `git log --oneline` | "Muéstrame las últimas fotos" | Para recordar qué hiciste |
| `git switch -c rama/nombre` | "Crea una copia paralela para experimentar" | Antes de un cambio riesgoso |
| `git push` | "Sube mis fotos a GitHub" | Al terminar el día |
| `git pull` | "Trae las fotos de los demás" | Al empezar el día |

---

## Tu primer ejercicio, ahora (10 minutos)

En la terminal, dentro de la carpeta `builder-lab`:

**1. Mira dónde estás**

```bash
git status
```

Debe decir *nothing to commit, working tree clean*. Eso significa: todo guardado.

**2. Crea un archivo**

```bash
mkdir -p notas
echo "Mi primera nota para el taller" > notas/prueba.md
git status
```

Ahora el archivo aparece como *untracked* (sin seguimiento): Git lo ve, pero no lo está guardando.

**3. Guárdalo**

```bash
git add notas/prueba.md
git status
git commit -m "docs: mi primera nota de prueba"
```

Después del `add`, el archivo pasa a verde ("staged": preparado para la foto).
Después del `commit`, `git status` vuelve a decir *clean*.

**4. Mira el historial**

```bash
git log --oneline
```

Ahí está tu foto, con su mensaje.

**5. Cambia algo y mira la diferencia**

Edita `notas/prueba.md` (con VS Code: `code notas/prueba.md`), cambia una palabra y guarda.
Luego:

```bash
git diff
```

Las líneas con `-` son lo que quitas; las que tienen `+`, lo que pones.

**6. Deshaz el cambio (sin miedo)**

```bash
git restore notas/prueba.md
git diff
```

Ya no hay diferencia: volviste a la última foto. **Eso es Git: poder equivocarte sin costo.**

---

## Lo que NO tienes que saber todavía

- Merge, rebase, cherry-pick, stash: no son necesarios para el programa.
- Qué es un "detached HEAD": si te pasa, escribe `/arranque` y el mentor te saca.
- Configurar SSH: el programa usa HTTPS con `gh auth login`.

---

## Las tres reglas del programa

1. **Un cambio, un commit.** No guardes cinco cosas en una sola foto: después no se puede deshacer una sin las otras.
2. **Mensajes que se entiendan.** `feat: agrego login con correo` dice algo; `cambios` no dice nada.
3. **Nada entra a `main` sin pull request.** Ni siquiera lo tuyo. Así alguien más lo ve.

---

## Para practicar después del viernes

Abre el mentor y escribe `/reto`. Te va a dar los retos de la sesión 1, uno a la vez, de tu nivel.
