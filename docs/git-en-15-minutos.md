# GitHub desde cero

**Cuándo leerlo:** antes del viernes, después de instalar o antes de instalar.
**Para qué:** que la sesión 1 no sea la primera vez que ves las palabras terminal, commit o repositorio.

---

## Quién le habla a quién

```mermaid
flowchart LR
    T["Tú<br/>escribes una instrucción"] --> V["Terminal<br/>entiende comandos"]
    V --> G["Git<br/>guarda fotos de tu trabajo"]
    G --> H["GitHub<br/>la copia en internet"]
    V --> M["Mentor IA<br/>lee tus archivos y propone cambios"]
    M --> G
    H -.-> L["El enlace de tu producto<br/>para compartirlo"]
```

El mentor vive dentro del repo: al clonarlo te bajas sus reglas (`CLAUDE.md`), sus comandos y las plantillas.
Por eso puede leer lo mismo que tú y subir cambios con Git.

## 1. La terminal

Una ventana donde escribes instrucciones en lugar de dar clic.

- **Mac:** Aplicaciones → Utilidades → Terminal.
- **Windows:** menú de inicio → PowerShell.

Escribes un comando, presionas Enter y aparece el resultado. Los cuatro que vas a usar:

| Comando | Qué hace |
|---|---|
| `pwd` | Dice en qué carpeta estás |
| `ls` | Lista lo que hay en la carpeta |
| `cd carpeta` | Entra a una carpeta |
| `clear` | Limpia la pantalla |

---

## 2. Git

Un programa que guarda **fotos** de tu trabajo. Cada foto lleva un mensaje que dice qué cambió. Se llama *commit*.

Piensa en el control de cambios de Word, con cuatro diferencias:

- funciona con cualquier archivo, no solo documentos
- guarda todas las versiones, no únicamente la última
- registra quién hizo cada cambio y cuándo
- permite que varias personas trabajen sobre los mismos archivos sin pisarse

Cuando algo se rompe, regresas a la foto anterior.

---

## 3. GitHub

Un sitio web donde vive una copia de tu proyecto, con todas sus fotos y mensajes. Tu cuenta es gratuita.

Sirve para tres cosas: tener respaldo, mostrar el avance y trabajar en equipo sobre el mismo proyecto.

Cuando entras a un repositorio en GitHub ves estas pestañas:

| Pestaña | Qué encuentras |
|---|---|
| **Code** | Los archivos del proyecto y el historial de commits |
| **Issues** | Tareas, dudas y errores, cada uno con su conversación |
| **Pull requests** | Propuestas de cambio esperando revisión |
| **Actions** | Procesos automáticos que corren solos (pruebas, publicación) |

El repo del programa está en [github.com/nabolom/builder-lab](https://github.com/nabolom/builder-lab). Ábrelo en el navegador y busca esas cuatro pestañas antes de seguir.

### Las siete palabras

| Palabra | Qué significa en la práctica |
|---|---|
| **Repositorio** (repo) | La carpeta del proyecto que Git vigila, con su historia completa |
| **Clonar** | Bajar una copia del repo a tu laptop. Se hace una vez |
| **Commit** | Guardar una foto de tus cambios con un mensaje que los describe |
| **Push** | Subir tus commits a GitHub |
| **Rama** | Una copia paralela del proyecto para probar sin tocar la versión principal |
| **Pull request** | Pedir que alguien revise tu rama antes de unirla a la principal |
| **Issue** | Una nota con una tarea, una duda o un error |

---

## 4. Videos, si prefieres verlo antes de hacerlo

| Tema | Video | Qué mirar |
|---|---|---|
| Terminal | [jonmircha · comandos básicos para Mac, Linux y Windows](https://www.youtube.com/watch?v=Pi0KVD4xTbc&t=975s) | Del minuto 16:15 al 36:00: `pwd`, `whoami`, `ls`, `cd`. Son 20 minutos |
| Git | [Fazt · curso práctico de Git](https://www.youtube.com/watch?v=HiXLkL42tMU) | Instalar, crear un repo, primer commit y historial |
| GitHub | [GitHub para quien nunca lo ha usado](https://www.youtube.com/watch?v=_UfQaa7KWZ8) | Qué es un repo, cómo crear la cuenta y cómo subir un archivo |

---

## 5. Los ocho comandos que importan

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

## 6. Tu primer ejercicio, ahora (10 minutos)

En la terminal, dentro de la carpeta `builder-lab`:

**1. Mira dónde estás**

```bash
git status
```

Debe decir *nothing to commit, working tree clean*: todo está guardado.

**2. Crea un archivo**

```bash
mkdir -p notas
echo "Mi primera nota para el taller" > notas/prueba.md
git status
```

El archivo aparece como *untracked* (sin seguimiento). Git lo ve y todavía no lo guarda.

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

Edita `notas/prueba.md` (con VS Code: `code notas/prueba.md`), cambia una palabra y guarda. Luego:

```bash
git diff
```

Las líneas con `-` son lo que quitas; las que tienen `+`, lo que pones.

**6. Deshaz el cambio**

```bash
git restore notas/prueba.md
git diff
```

Ya no hay diferencia: volviste a la última foto.

**7. Súbelo**

```bash
git push
```

Si es la primera vez que subes desde esta rama, Git imprime el comando exacto que falta. Cópialo tal cual.

---

## 7. Lo que no necesitas saber todavía

- Merge, rebase, cherry-pick, stash: no se usan en el programa.
- Qué es un "detached HEAD": si te aparece, escribe `/arranque` y el mentor te saca.
- Configurar SSH: el programa usa HTTPS con `gh auth login`.

---

## 8. Las tres reglas del programa

1. **Un cambio, un commit.** No guardes cinco cosas en una sola foto: después no puedes deshacer una sin las otras.
2. **Mensajes que se entiendan.** `feat: agrego login con correo` dice algo; `cambios` no dice nada.
3. **Nada entra a `main` sin pull request.** Aunque sea tuyo: así alguien más lo revisa.

---

## Para practicar después del viernes

Abre el mentor y escribe `/reto`. Te da los retos de la sesión 1, uno a la vez, de tu nivel.
