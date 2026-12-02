# Pre-work · kit por sesión

Cada sesión tiene su pre-work: una guía que se manda por correo, un script de verificación y una forma
de comprobar que la persona llegó lista. La idea es que el tiempo en vivo se use para construir: la instalación se resuelve antes.

## Sesión 1 · Del problema al PRD (entrega: jueves 3 dic, 18:00)

| Archivo | Qué es |
|---|---|
| `Pre-work-Sesion-01.pdf` | La guía que recibe el equipo: 10 páginas. Cuenta de GitHub y plan de IA (p. 3), terminal, Git y GitHub desde cero con videos (p. 4), ruta Mac, ruta Windows, verificación y ficha de problemas reales |
| `prework-s1.html` | Fuente de la guía (para editar y volver a exportar) |
| `email-s1.html` / `email-s1.txt` | El correo de invitación, en HTML y en texto |
| `../instalacion-mac.md` / `../instalacion-windows.md` | Guías largas, con la solución a cada error |
| `sitio/` | Versión web del pre-work para Netlify: checklist con avance guardado, campo de usuario de GitHub y comentario de bloqueo. Las respuestas llegan por Netlify Forms |
| `../git-en-15-minutos.md` | GitHub desde cero: terminal, Git, GitHub, videos y primer ejercicio |

**Cómo se comprueba que llegaron:** responden el correo con la salida de `scripts/arranque.sh`
(o `arranque.ps1`), su sistema, su nivel y sus tres problemas reales. Quien no responde, recibe un mensaje directo.

**Bloque de rescate:** jueves previo a cada sesión, 17:00–18:30, en vivo. Es soporte
uno a uno para desbloquear instalaciones.

## Cómo se edita la guía

1. Cambia el contenido en `prework-s1.html` (el CSS está arriba, comentado por secciones).
2. Exporta a PDF con Chrome: `--headless=new --print-to-pdf="Pre-work-Sesion-01.pdf" --no-pdf-header-footer archivo.html`.
3. Revisa las 10 páginas antes de mandarla: las tablas y los bloques de comandos se desbordan fácil.

## Pre-work de las siguientes sesiones (borrador)

| Sesión | Qué se pedirá | Evidencia |
|---|---|---|
| S2 · 11 dic | Cuenta de Figma, producto corriendo en local, PRD actualizado | Captura de `npm run dev` y enlace al PRD |
| S3 · 14/15 dic | CLI de Supabase y Vercel, cuentas creadas, Vercel conectado con GitHub | `supabase --version`, `vercel --version` |
| S4 · enero | Llave de la API de Claude con crédito y límite de gasto, Sentry, PostHog, guion de demo | Captura del límite de gasto y guion a medias |
