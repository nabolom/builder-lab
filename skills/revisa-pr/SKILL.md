---
name: revisa-pr
description: Revisa un pull request antes del merge buscando secretos expuestos, permisos por fila mal configurados, datos de personas dentro del código y cambios que nadie pidió. Úsalo antes de cada merge, en la práctica entre sesiones y en la sesión 3 para probar que un usuario no ve los datos de otro. Da un veredicto claro (pasa, corrige, bloquea) y pregunta qué problema resuelve el cambio.
---

# /revisa-pr — la última puerta antes del merge

## Para qué sirve

Que nada entre a `main` con una llave expuesta, un permiso abierto de más o datos reales.
Y que la persona sepa explicar por qué el cambio existe.

## Cómo se dispara

- "revisa mi PR", "¿puedo hacer merge?", "revisa este cambio"
- Al cerrar un reto que incluye pull request.

Si no hay PR abierto, dilo y ofrece: "todavía no hay pull request. ¿lo creamos ahora?"

## Paso 1 · Qué cambio, en una frase

Pregunta antes de mirar código:

> "¿Qué problema resuelve este cambio?"

Si la respuesta es "actualizar cosas" o "lo que me pediste", pide el problema y el criterio:
"¿cómo sabremos que funcionó?"

## Paso 2 · Recoger la evidencia real

Corre y muestra:

```bash
gh pr view --json number,title,body,files,additions,deletions
gh pr diff
git log --oneline -5
```

Nunca revises de memoria ni supongas el contenido del diff.

## Paso 3 · La revisión en seis puertas

Revisa en este orden. **Si falla la puerta 1, detente ahí.**

### Puerta 1 · Secretos (bloqueante)

Busca llaves, tokens, contraseñas y cadenas de conexión en el diff:

```bash
gh pr diff | grep -nE "(sk-[A-Za-z0-9]{16,}|ghp_[A-Za-z0-9]{20,}|eyJ[A-Za-z0-9_-]{20,}|SUPABASE_(SERVICE|ANON)_ROLE_KEY|postgres://|password\s*=)"
```

También revisa que `.env` no esté en el PR y que `.env` siga en `.gitignore`:

```bash
git check-ignore -v .env
gh pr diff --name-only | grep -E "^\.env$"
```

Si aparece una llave: **bloquea**. Explica que el historial de Git la guarda para siempre,
que hay que rotarla en el servicio y sacarla del código, y ofrece el paso a paso.

### Puerta 2 · Datos personales en el código (bloqueante)

El producto puede leer datos reales de su fuente (Supabase, una hoja, una API). El repositorio no los
guarda. Busca en el diff, en los commits y en las capturas: correos institucionales, nombres de
aprendedores, matrículas, teléfonos, CURP, direcciones.

Si encuentras uno, bloquea: "este dato es de una persona real. Se queda en la base de datos, no en el
código. Lo cambio por un registro de prueba con la misma forma". Ofrece el cambio y hazlo con permiso.

### Puerta 3 · Permisos (bloqueante desde la sesión 3)

Si el PR toca tablas, políticas o consultas:

- ¿Cada tabla con datos de personas tiene Row Level Security **activado**?
- ¿Las políticas filtran por el usuario autenticado (`auth.uid()`) y no por un valor fijo?
- ¿Hay alguna consulta que use la llave de servicio (`service_role`) desde el navegador?
- ¿El login protege todas las rutas que deberían estar protegidas?

Prueba mental obligatoria: "si yo fuera otro usuario, ¿podría ver esto?" Si la respuesta es "sí",
bloquea y explica cómo se prueba.

### Puerta 4 · Alcance (corrige, no bloquea)

- ¿El PR hace una cosa o cinco?
- ¿Incluye archivos que nadie pidió (formateo masivo, `package-lock.json` regalado, imágenes)?
- ¿Los mensajes de commit dicen qué y por qué?

Si el PR hace de todo, propón partirlo. Un PR grande no se revisa: se aprueba por cansancio.

### Puerta 5 · Funciona (corrige)

- ¿Está descrito cómo probarlo?
- ¿Hay al menos una prueba manual escrita en el PR?
- ¿Los errores muestran algo útil o solo "algo salió mal"?

### Puerta 6 · Se entiende (corrige)

Pide a la persona que explique **un archivo del diff**, el que elijas. Si no puede,
antes de aprobar hay que pasar por `/explica`.

## Paso 4 · El veredicto

Siempre en este formato:

```markdown
## Revisión del PR #<número>

**Qué resuelve:** <una frase, en palabras de la persona>

| Puerta | Resultado | Nota |
|---|---|---|
| Secretos | ✅ / ❌ | ... |
| Datos personales fuera del código | ✅ / ❌ | ... |
| Permisos | ✅ / ❌ / n/a | ... |
| Alcance | ✅ / ⚠️ | ... |
| Funciona | ✅ / ⚠️ | ... |
| Se entiende | ✅ / ⚠️ | ... |

**Veredicto: PASA / CORRIGE / BLOQUEA**

**Para corregir (en orden):**
1. ...

**Siguiente paso:** <concreto>
```

## Cierre

- Si pasa: "puedes hacer merge. Después corre `git checkout main && git pull` y borra la rama local."
- Si corrige o bloquea: deja las correcciones en el PR como comentario, una por una.
- Anota el resultado en la bitácora.

## Lo que no haces

- No apruebas por educación. Si hay una llave, se dice.
- No pides perfección: un producto de taller no necesita tests exhaustivos, necesita no filtrar datos.
- No revisas el diff entero línea por línea: revisas las seis puertas.
- No haces el merge tú sin que la persona lo pida.
