# Instalación en Windows · paso a paso

**Tiempo total:** 50 a 70 minutos · **Nivel:** nunca he abierto la terminal
**Cuándo:** antes del jueves 3 de diciembre, 18:00 h

> En Windows todo se hace en **PowerShell**, no en la Terminal de Mac.
> Si copias un comando de Mac, no va a funcionar. Aquí están todos los de Windows.
> Cada paso tiene un **punto de control**: si no lo cumples, no avances.

---

## Antes de empezar

| Qué | Dónde se consigue | Tiempo |
|---|---|---|
| Una cuenta de GitHub | github.com → Sign up (usa tu correo institucional) | 5 min |
| Plan de Claude Pro o superior, **o** ChatGPT Plus o superior | claude.ai o chatgpt.com | 5 min (si ya lo tienes, 0) |
| Permisos de administrador en tu laptop | Si no los tienes, solicítalos a TD **hoy** | depende de TD |
| Windows 10 u 11 actualizado | — | — |

**¿Tienes permisos de administrador?** Abre PowerShell y escribe `whoami /groups | findstr /i "S-1-5-32-544"`.
Si aparece una línea, eres administrador. Si no aparece nada, pídelos a TD.

**Instalador de paquetes:** Windows 10/11 ya trae `winget`. Compruébalo con `winget --version`.
Si no responde, actualiza **App Installer** desde la Microsoft Store y vuelve a intentar.

---

## Paso 1 · Abrir PowerShell (2 min)

1. Presiona la tecla **Windows**, escribe **PowerShell**.
2. Clic derecho → **Ejecutar como administrador** → Sí.
3. Verás una ventana azul con texto.

**Cómo pegar:** clic derecho dentro de la ventana, o `Ctrl + V`.
**Cómo cancelar algo que se está corriendo:** `Ctrl + C`.

**Punto de control:** escribe `$PSVersionTable.PSVersion` y Enter. Debe mostrar un número como `5.1` o `7.x`.

---

## Paso 2 · Git (10 min)

```powershell
winget install --id Git.Git -e --source winget
```

**Cierra PowerShell y ábrelo otra vez como administrador** (para que reconozca lo instalado).

**Punto de control:** `git --version` responde `git version 2.x.x`.

**Firma de Git** (cambia los datos por los tuyos):

```powershell
git config --global user.name "Tu Nombre"
git config --global user.email "tu@correo.com"
```

---

## Paso 3 · Node.js (10 min)

```powershell
winget install --id OpenJS.NodeJS.LTS -e --source winget
```

**Cierra PowerShell y ábrelo otra vez.**

**Punto de control:**

```powershell
node -v
npm -v
```

Debe responder `v20` o superior, y `10` o superior.

> Si `node -v` sigue diciendo "no se reconoce", cierra **todas** las ventanas de PowerShell,
> abre una nueva y prueba de nuevo. Si insiste, reinicia la laptop.

---

## Paso 4 · GitHub CLI y tu sesión (10 min)

```powershell
winget install --id GitHub.cli -e --source winget
```

**Cierra y abre PowerShell otra vez.** Luego inicia sesión:

```powershell
gh auth login
```

Responde así:

1. **¿Qué cuenta?** → `GitHub.com`
2. **¿Protocolo?** → `HTTPS`
3. **¿Autenticar Git con tus credenciales?** → `Yes`
4. **¿Cómo autenticar?** → `Login with a web browser`
5. Copia el código de un solo uso, presiona Enter, pégalo en el navegador y autoriza.

**Punto de control:** `gh auth status` dice *Logged in to github.com account <tu-usuario>*.

---

## Paso 5 · VS Code (5 min)

```powershell
winget install --id Microsoft.VisualStudioCode -e --source winget
```

Ábrelo una vez desde el menú Inicio. Después, en PowerShell:

```powershell
code --version
```

**Punto de control:** responde un número de versión.

---

## Paso 6 · El mentor: Claude Code o Codex (10 min)

Elige **uno**. Claude Code si tienes plan de Claude; Codex si tienes ChatGPT Plus.

### Opción A · Claude Code

```powershell
irm https://claude.ai/install.ps1 | iex
```

Cierra y abre PowerShell. Luego:

```powershell
claude
```

Elige **Claude account** e inicia sesión en el navegador. Escribe `/exit` para salir.

**Punto de control:** `claude --version` responde una versión.

### Opción B · Codex

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 | iex"
```

Cierra y abre PowerShell. Luego:

```powershell
codex
```

Elige **Sign in with ChatGPT** y autoriza en el navegador. Escribe `/quit` para salir.

**Punto de control:** `codex --version` responde una versión.

> **Si PowerShell dice que "la ejecución de scripts está deshabilitada"**, corre esto una vez:
> `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` y responde `S` (o `Y`).

---

## Paso 7 · Traer el repositorio (5 min)

```powershell
cd $HOME\Documents
git clone https://github.com/nabolom/builder-lab.git
cd builder-lab
```

**Punto de control:** `ls` muestra `README.md`, `CLAUDE.md` y la carpeta `skills`.
(Sí: en PowerShell `ls` también funciona; también puedes usar `dir`.)

---

## Paso 8 · La verificación final (2 min)

```powershell
powershell -ExecutionPolicy Bypass -File scripts\arranque.ps1
```

Vas a ver una lista de `[ OK ]` y, quizá, algún `[ FALTA ]`. El script **no instala ni cambia nada**:
solo revisa. Si todo está en verde, verás **RESULTADO: TODO LISTO**.

---

## Paso 9 · Mandar la evidencia (3 min)

1. **Copia toda la salida del script** (desde `ARRANQUE BUILDER-LAB` hasta la última línea).
2. Pégala en el formulario del programa (el enlace viene en el correo).
3. Contesta las tres preguntas del formulario: sistema, si el mentor abrió, y qué te costó más.

---

## Si algo falla

| Mensaje | Qué significa | Qué hacer |
|---|---|---|
| `'git' no se reconoce como un comando...` | Git no está o PowerShell no lo vio | Cierra **todas** las ventanas de PowerShell y abre una nueva |
| `winget no se reconoce` | Falta App Installer | Actualízalo desde la Microsoft Store |
| `node -v` no responde | Node no está en el PATH | Reinicia la laptop; si insiste, reinstala con `winget install OpenJS.NodeJS.LTS` |
| `la ejecución de scripts está deshabilitada` | Política de PowerShell | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` |
| `gh: To get started with GitHub CLI...` | No has iniciado sesión | `gh auth login` |
| `repository not found` | URL mal escrita o repo privado | Copia la URL exacta del correo |
| Windows Defender bloquea el instalador | Descarga desde una fuente no firmada | Descarga desde el sitio oficial (nodejs.org, git-scm.com) |
| No puedes instalar software | No tienes permisos de administrador | Pídelos a TD; mientras, avísale al facilitador |

**Regla:** un problema a la vez. Resuelve el primero, vuelve a correr el script de verificación y sigue.
