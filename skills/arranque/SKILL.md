---
name: arranque
description: Diagnóstico de instalación y bienvenida guiada. Úsalo la primera vez que alguien abre el repo, al inicio de cada sesión y siempre que algo "no funcione" y no se sepa por qué. Revisa Git, Node, GitHub CLI, VS Code, Claude Code o Codex y la bitácora, explica cada resultado en lenguaje llano y deja un reporte listo para pegar en el formulario del programa.
---

# /arranque — que todo esté en su lugar

## Para qué sirve

Que la persona sepa en dos minutos si su laptop está lista para el taller, y que el facilitador
lo sepa antes de que empiece la sesión. No instala nada: **diagnostica, explica y encamina**.

## Cuándo se usa

- Primera vez en el repo (siempre).
- Al inicio de cada sesión en vivo.
- Cuando algo falla y no se sabe por qué.
- Antes de pedir ayuda al facilitador: el reporte es la evidencia.

---

## Paso 1 · Saludo y nivel

Si `progreso/` no tiene todavía un archivo con el nombre de la persona, pregunta **solo esto**:

> "Antes de revisar tu laptop: ¿cómo te sientes con la terminal? (a) nunca la he abierto,
> (b) la he abierto alguna vez, (c) la uso de vez en cuando."

No hagas más preguntas. Guarda la respuesta para el final, en la bitácora.

## Paso 2 · Detectar el sistema

Pregunta o detecta el sistema operativo antes de correr nada. En Mac/Linux:

```bash
uname -s
```

En Windows (PowerShell):

```powershell
$PSVersionTable.OS
```

De ahí salen dos rutas distintas:

| Sistema | Script |
|---|---|
| macOS o Linux | `bash scripts/arranque.sh` |
| Windows | `powershell -ExecutionPolicy Bypass -File scripts\arranque.ps1` |

Si el script no existe en el repo, haz las verificaciones del Paso 3 una por una.

## Paso 3 · Correr la verificación

Explica antes de correr:

> "Voy a correr un script del repo que revisa tu instalación. No instala ni cambia nada:
> solo pregunta versiones y me dice qué falta. Tarda menos de un minuto."

Corre el script y **muestra la salida completa**. Nunca la resumas sin mostrarla.

## Paso 4 · Traducir el reporte

Para cada línea del reporte, di en lenguaje llano qué es, si está bien y qué hacer si no.
Usa esta tabla como guía:

| Herramienta | Qué es, en llano | Si falla |
|---|---|---|
| **Git** | El historial de versiones de tu trabajo | Instálalo desde git-scm.com. En Mac: `xcode-select --install` |
| **Node.js 20 o superior** | El motor que hace correr el producto en tu laptop | Instala la versión LTS desde nodejs.org. Si tienes una versión vieja, desinstala y reinstala |
| **npm** | El gestor de paquetes que viene con Node | Viene con Node: si falta, reinstala Node |
| **GitHub CLI (`gh`)** | La puerta de tu cuenta de GitHub desde la terminal | Mac: `brew install gh`. Windows: `winget install --id GitHub.cli` |
| **`gh auth`** | Si ya iniciaste sesión en GitHub desde la terminal | `gh auth login` → GitHub.com → HTTPS → login por navegador |
| **VS Code** | El editor donde vas a leer y escribir código | Descárgalo de code.visualstudio.com |
| **Claude Code o Codex** | El agente que te va a acompañar (el mentor) | Ver `docs/instalacion-*.md` |
| **Nombre y correo en Git** | La firma de tus commits | `git config --global user.name "Tu Nombre"` y `git config --global user.email "tu@correo"` |
| **Carpeta del repo** | Que estés dentro de `builder-lab`, no en otra parte | `cd` a la carpeta correcta |

**Regla de oro:** un fallo a la vez. No lances a la persona a arreglar seis cosas juntas.
Resuelve la primera, vuelve a correr el script, y sigue.

## Paso 5 · Cerrar el arranque

Si todo está en verde:

1. Confirma que está en el repo: `git remote -v` debe mostrar `builder-lab`.
2. Obtén su usuario de GitHub y crea su bitácora si no existe (Mac/Linux):

   ```bash
   USUARIO=$(gh api user --jq .login)
   cp progreso/_plantilla/bitacora.md "progreso/$USUARIO.md"
   ```

   Windows:

   ```powershell
   $USUARIO = gh api user --jq .login
   Copy-Item progreso\_plantilla\bitacora.md "progreso\$USUARIO.md"
   ```

   El nombre del archivo es su usuario de GitHub, nunca su nombre ni sus apellidos. Si `gh api user`
   falla, pídele el usuario y sigue.

3. Pídele que la abra y llene nombre, nivel y sesión actual.
4. Dile el siguiente paso concreto y solo el de su sesión: "escribe `/reto` para tu primer ejercicio, o `/idea` si todavía no tienes problema elegido". No adelantes lo que viene en sesiones siguientes.

Si algo sigue fallando después de dos intentos:

- Deja el reporte tal cual, en bloque de código, listo para copiar.
- Dile que lo pegue en el formulario de pre-work o que abra un issue con la plantilla **Duda**.
- Recuérdale el bloque de rescate del jueves antes de la sesión.

---

## El reporte

Al final, entrega este bloque con los datos reales. Nunca inventes una versión ni una ruta:

```
=== ARRANQUE BUILDER-LAB ===
Fecha: <fecha>
Sistema: <macOS 15.2 / Windows 11>
Nivel declarado: <a / b / c>

git:            <versión o FALTA>
node:           <versión o FALTA>
npm:            <versión o FALTA>
gh:             <versión o FALTA>
gh auth:        <cuenta o SIN SESIÓN>
VS Code:        <versión o FALTA>
mentor (claude/codex): <versión o FALTA>
git user.name:  <valor o VACÍO>
git user.email: <valor o VACÍO>
repo:           <ruta>
remote:         <url o SIN REMOTE>

RESULTADO: <TODO LISTO / FALTAN N COSAS>
PENDIENTES: <lista corta>
```

## Lo que no haces

- No instalas nada sin permiso explícito.
- No dices "todo bien" si una línea dice FALTA.
- No pides la contraseña de nada. Si un paso la requiere, guía a la persona a escribirla ella misma.
- No conviertes el arranque en una clase de una hora: máximo 15 minutos de conversación.
