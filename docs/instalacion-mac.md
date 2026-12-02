# Instalación en Mac · paso a paso

**Tiempo total:** 45 a 60 minutos · **Nivel:** nunca he abierto la terminal
**Cuándo:** antes del jueves 3 de diciembre, 18:00 h

> Hazlo con calma y sin prisa. Si algo falla, no lo resuelvas a la fuerza:
> copia el mensaje de error y pégalo en el formulario, o abre un issue en el repo.
> Cada paso tiene un **punto de control**: si no lo cumples, no avances.

---

## Antes de empezar

Necesitas tener a mano:

| Qué | Dónde se consigue | Tiempo |
|---|---|---|
| Una cuenta de GitHub | github.com → Sign up (usa tu correo institucional) | 5 min |
| Plan de Claude Pro o superior, **o** ChatGPT Plus o superior | claude.ai o chatgpt.com | 5 min (si ya lo tienes, 0) |
| Permisos de administrador en tu Mac | Si no los tienes, solicítalos a TD **hoy** | depende de TD |
| Tu Mac cargada y conectada a internet estable | — | — |

**¿Tienes permisos de administrador?** Compruébalo: abre **Terminal** y escribe `sudo -v`.
Si te pide tu contraseña y la acepta, sí los tienes. Si dice "no está en el archivo sudoers",
no los tienes y necesitas pedirlos a TD antes de continuar.

---

## Paso 1 · Abrir la Terminal (2 min)

1. Presiona `Cmd + Espacio`, escribe **Terminal** y presiona Enter.
2. Verás una ventana con texto. Eso es todo: no hay que tenerle miedo.

**Qué es:** una ventana donde le pides cosas a la Mac escribiendo en lugar de hacer clic.
**Cómo pegar:** `Cmd + V`. **Cómo cancelar algo que se está corriendo:** `Ctrl + C`.

**Punto de control:** escribe `whoami` y Enter. Debe responder tu nombre de usuario de la Mac.

---

## Paso 2 · Git (5 min)

Git ya viene en la mayoría de las Mac. Compruébalo:

```bash
git --version
```

- **Si responde algo como `git version 2.x.x`**, ya está. Sigue al paso 3.
- **Si dice "no se encontró el comando"**, instálalo:

```bash
xcode-select --install
```

Se abre una ventanilla; dale **Instalar** y espera. Puede tardar 10 minutos.

**Firma de Git** (para que tus commits lleven tu nombre). Cambia los datos por los tuyos:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@correo.com"
```

**Punto de control:** `git --version` responde una versión y `git config --global user.name` responde tu nombre.

---

## Paso 3 · Node.js (10 min)

Node es el motor que hace correr el producto en tu laptop.

1. Entra a **https://nodejs.org**
2. Descarga el botón que dice **LTS** (no "Current").
3. Abre el archivo `.pkg` que se descargó y dale *Continuar* hasta el final.
4. **Cierra la Terminal y vuelve a abrirla** (importante: así reconoce lo instalado).

**Punto de control:**

```bash
node -v
npm -v
```

Debe responder `v20` o superior, y `10` o superior.

---

## Paso 4 · GitHub CLI y tu sesión (10 min)

El GitHub CLI (`gh`) es la puerta a tu cuenta de GitHub desde la terminal.

**Opción A (recomendada si tienes Homebrew):**

```bash
brew install gh
```

**Opción B (si no tienes Homebrew):** descarga el instalador `.pkg` desde
https://github.com/cli/cli/releases/latest (archivo `gh_x.x.x_macOS_arm64.pkg` en Mac nuevas,
o `amd64` si tu Mac es Intel).

**Ahora inicia sesión:**

```bash
gh auth login
```

Responde así, en este orden:

1. **¿Qué cuenta?** → `GitHub.com`
2. **¿Protocolo?** → `HTTPS`
3. **¿Autenticar Git con tus credenciales?** → `Yes`
4. **¿Cómo autenticar?** → `Login with a web browser`
5. Copia el código de un solo uso que aparece, presiona Enter, pega el código en el navegador y autoriza.

**Punto de control:** `gh auth status` dice *Logged in to github.com account <tu-usuario>*.

> **Si dice "token inválido" o "keyring"**, corre `gh auth logout` y repite `gh auth login`.

---

## Paso 5 · VS Code (5 min)

1. Descarga **https://code.visualstudio.com** → botón para macOS.
2. Abre el `.zip`, arrastra **Visual Studio Code** a la carpeta **Aplicaciones**.
3. Ábrelo una vez. Si pregunta si confías en los autores, acepta.
4. Para tener el comando `code` en la terminal: `Cmd + Shift + P` → escribe
   *Shell Command: Install 'code' command in PATH* → Enter.

**Punto de control:** en la Terminal, `code --version` responde un número de versión.
(En Mac nuevas puede pedirte instalar las *Command Line Developer Tools*; acepta.)

---

## Paso 6 · El mentor: Claude Code o Codex (10 min)

Elige **uno**. Claude Code si tienes plan de Claude; Codex si tienes ChatGPT Plus.
No necesitas los dos.

### Opción A · Claude Code

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Cierra y vuelve a abrir la Terminal. Luego:

```bash
claude
```

La primera vez te pide iniciar sesión: elige **Claude account** y autoriza en el navegador.
Cuando estés dentro, escribe `/exit` para salir.

**Punto de control:** `claude --version` responde una versión.

### Opción B · Codex

```bash
curl -fsSL https://chatgpt.com/codex/install.sh | sh
```

Cierra y vuelve a abrir la Terminal. Luego:

```bash
codex
```

Elige **Sign in with ChatGPT** y autoriza en el navegador. Escribe `/quit` para salir.

**Punto de control:** `codex --version` responde una versión.

> Si tu plan es gratuito, el mentor no va a funcionar bien en el programa.
> Avisa al facilitador antes del viernes para buscar alternativa.

---

## Paso 7 · Traer el repositorio (5 min)

```bash
cd ~/Documents
git clone https://github.com/nabolom/builder-lab.git
cd builder-lab
```

**Qué acabas de hacer:** copiar la carpeta del programa a tu Mac, en *Documentos*.

**Punto de control:** `ls` muestra archivos como `README.md`, `CLAUDE.md` y la carpeta `skills`.

---

## Paso 8 · La verificación final (2 min)

```bash
bash scripts/arranque.sh
```

Vas a ver una lista de `[ OK ]` y, quizá, algún `[ FALTA ]`. El script **no instala ni cambia nada**:
solo revisa. Si todo está en verde, verás **RESULTADO: TODO LISTO**.

Si algo falta, el script te dice qué hacer en la misma línea.

---

## Paso 9 · Mandar la evidencia (3 min)

1. **Copia toda la salida del script** (desde `ARRANQUE BUILDER-LAB` hasta la última línea).
2. Pégala en el formulario del programa (el enlace viene en el correo).
3. Contesta las tres preguntas del formulario: sistema, si el mentor abrió, y qué te costó más.

Eso es todo. Con eso el facilitador sabe cómo empiezas y prepara el viernes.

---

## Si algo falla

| Mensaje | Qué significa | Qué hacer |
|---|---|---|
| `command not found: git` | Git no está instalado | `xcode-select --install` |
| `command not found: node` | Node no está o la Terminal no lo vio | Reinstala el LTS y **cierra y abre la Terminal** |
| `EACCES: permission denied` | Falta permiso de escritura en una carpeta | No uses `sudo`. Escribe al facilitador con el mensaje completo |
| `command not found: gh` | GitHub CLI no está | `brew install gh` o el `.pkg` de GitHub |
| `gh: To get started with GitHub CLI, please run: gh auth login` | No has iniciado sesión | `gh auth login` |
| `repository not found` al clonar | La URL está mal escrita o el repo es privado | Copia la URL exacta del correo |
| `zsh: command not found: claude` | El instalador no quedó en el PATH | Cierra la Terminal, ábrela otra vez y repite `claude --version` |
| La Mac dice que no puedes instalar software | No tienes permisos de administrador | Solicítalos a TD; mientras, avísale al facilitador |

**Regla:** un problema a la vez. Resuelve el primero, vuelve a correr `bash scripts/arranque.sh`,
y sigue. No intentes arreglar cinco cosas juntas.
