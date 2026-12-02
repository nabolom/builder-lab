#!/usr/bin/env bash
# ============================================================
#  builder-lab · arranque (macOS y Linux)
#  Revisa tu instalación. No instala nada, no cambia nada.
#  Uso:  bash scripts/arranque.sh
# ============================================================

ok=0; faltan=0; pendientes=""

linea() { printf '%s\n' "------------------------------------------------------------"; }
bueno() { printf '[ OK ]    %-14s %s\n' "$1" "$2"; ok=$((ok+1)); }
aviso() { printf '[ AVISO ] %-14s %s\n' "$1" "$2"; }
malo()  { printf '[ FALTA ] %-14s %s\n' "$1" "$2"; faltan=$((faltan+1)); pendientes="$pendientes
  - $1: $2"; }

linea
printf '  ARRANQUE BUILDER-LAB\n'
printf '  Fecha: %s\n' "$(date '+%Y-%m-%d %H:%M')"
printf '  Sistema: %s %s\n' "$(uname -s)" "$(uname -r)"
printf '  Carpeta: %s\n' "$(pwd)"
linea

# --- Sistema operativo
case "$(uname -s)" in
  Darwin) bueno "sistema" "macOS detectado" ;;
  Linux)  bueno "sistema" "Linux detectado" ;;
  *)      malo "sistema" "no es macOS ni Linux; usa scripts/arranque.ps1 en Windows" ;;
esac

# --- Git
if command -v git >/dev/null 2>&1; then
  bueno "git" "$(git --version 2>/dev/null | head -1)"
else
  malo "git" "no está instalado. Instálalo desde https://git-scm.com o corre: xcode-select --install"
fi

# --- Node
if command -v node >/dev/null 2>&1; then
  v=$(node -v 2>/dev/null)
  major=$(printf '%s' "$v" | sed 's/^v//' | cut -d. -f1)
  if [ "${major:-0}" -ge 20 ] 2>/dev/null; then
    bueno "node" "$v"
  else
    malo "node" "tienes $v y necesitas 20 o superior. Instala la versión LTS en https://nodejs.org"
  fi
else
  malo "node" "no está instalado. Descarga la versión LTS en https://nodejs.org"
fi

# --- npm
if command -v npm >/dev/null 2>&1; then
  bueno "npm" "$(npm -v 2>/dev/null)"
else
  malo "npm" "viene con Node. Si falta, reinstala Node desde https://nodejs.org"
fi

# --- GitHub CLI
if command -v gh >/dev/null 2>&1; then
  bueno "gh" "$(gh --version 2>/dev/null | head -1)"
  if gh auth status >/dev/null 2>&1; then
    cuenta=$(gh api user --jq .login 2>/dev/null)
    bueno "gh auth" "sesión iniciada como ${cuenta:-tu cuenta}"
  else
    malo "gh auth" "no has iniciado sesión. Corre: gh auth login"
  fi
else
  malo "gh" "no está instalado. Corre: brew install gh"
fi

# --- Firma de Git
n=$(git config --global user.name 2>/dev/null)
e=$(git config --global user.email 2>/dev/null)
if [ -n "$n" ] && [ -n "$e" ]; then
  bueno "firma git" "$n <$e>"
else
  malo "firma git" "falta nombre o correo. Corre: git config --global user.name \"Tu Nombre\" y git config --global user.email \"tu@correo\""
fi

# --- Mentor
if command -v claude >/dev/null 2>&1; then
  bueno "mentor" "Claude Code $(claude --version 2>/dev/null | head -1)"
elif command -v codex >/dev/null 2>&1; then
  bueno "mentor" "Codex $(codex --version 2>/dev/null | head -1)"
else
  malo "mentor" "no encuentro Claude Code ni Codex. Revisa la guía de instalación del programa"
fi

# --- VS Code
if command -v code >/dev/null 2>&1; then
  bueno "VS Code" "comando code disponible"
elif [ -d "/Applications/Visual Studio Code.app" ]; then
  bueno "VS Code" "instalado (el comando 'code' no está enlazado; no es grave)"
else
  malo "VS Code" "no está instalado. Descárgalo en https://code.visualstudio.com"
fi

# --- ¿Estamos dentro del repo?
if [ -f "README.md" ] && [ -d "skills" ]; then
  bueno "repo" "estás dentro de builder-lab"
else
  malo "repo" "no pareces estar dentro de builder-lab. Corre: cd builder-lab"
fi

# --- Remoto
remote=$(git remote get-url origin 2>/dev/null)
if [ -n "$remote" ]; then
  bueno "remote" "$remote"
else
  malo "remote" "esta carpeta no está conectada a GitHub. Revisa: git remote -v"
fi

# --- Protección de secretos
if [ -f ".gitignore" ] && grep -qE '^\.env$' .gitignore 2>/dev/null; then
  bueno "secretos" ".env está bloqueado por .gitignore"
else
  malo "secretos" "el .gitignore no bloquea .env; avisa al facilitador antes de hacer commit"
fi

linea
if [ "$faltan" -eq 0 ]; then
  printf '  RESULTADO: TODO LISTO (%d revisiones)\n' "$ok"
  printf '  Siguiente paso: escribe /arranque en tu mentor, o abre el repo en VS Code.\n'
  linea
  exit 0
else
  command -v supabase >/dev/null 2>&1 || aviso "supabase" "se instala para la sesión 3"
  command -v vercel   >/dev/null 2>&1 || aviso "vercel"   "se instala para la sesión 3"
  printf '  RESULTADO: FALTAN %d COSAS\n' "$faltan"
  printf '  PENDIENTES:%s\n' "$pendientes"
  printf '\n  Copia TODO este texto y pégalo en el formulario del pre-work.\n'
  printf '  Si no sabes cómo resolverlo, el mentor te guía: escribe /arranque.\n'
  linea
  exit 1
fi
