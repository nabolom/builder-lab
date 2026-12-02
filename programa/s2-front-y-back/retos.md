# Retos · Sesión 2 · Principios de front y back

**Capas del ciclo:** 2 · Diseñar · 5 · Frontend · 4 · Backend y APIs
**Entregable de la sesión:** 3 pantallas navegables y una ruta de API con datos de ejemplo

---

### R0 · Corre tu producto en tu máquina `[a]`
**Practicas:** abrir el repo que creaste en la sesión 1 y verlo funcionando.
1. Si todavía no tienes el repo, créalo desde https://github.com/nabolom/builder-producto con **Use this template** y márcalo como privado.
2. Clónalo dentro de `~/dev`, entra a la carpeta e instala: `npm install` y `npm run dev`.
4. Abre http://localhost:3000 y luego http://localhost:3000/api/saludo.

**Evidencia:** captura de las dos direcciones abiertas y el enlace de tu repo en la bitácora.
**Aprendes:** un repo nuevo nace de una plantilla y corre en tu máquina en dos comandos.

### R0b · Las tres pantallas de tu producto `[a]`
**Practicas:** bajar tu problema a pantallas antes de escribir código.
1. Pide al mentor: "Vamos a definir las tres pantallas de mi producto".
2. Escribe en `docs/pantallas.md` de tu repo qué ve la persona en cada una y qué hace.
3. La primera pantalla debe funcionar en un teléfono sin hacer zoom.

**Evidencia:** `docs/pantallas.md` en un pull request de tu repo.
**Aprendes:** una pantalla se define por lo que la persona hace en ella.

### R1 · El recorrido de un clic `[a]`
**Practicas:** saber qué pasa entre el clic y la respuesta.
1. Abre las DevTools (F12 o Cmd+Option+I) en la pestaña **Network**.
2. Haz clic en algo de tu producto y observa la petición.
3. Identifica: método (GET/POST), ruta, código de respuesta (200, 404...).
4. Dibuja en papel las cuatro cajas: navegador → servidor → API → base de datos, y pon el clic.

**Evidencia:** una foto de tu dibujo y el código de respuesta que viste.

### R2 · Una pantalla que cambia sin recargar `[b]`
**Practicas:** estado en React.
1. Pide al mentor una pantalla con un botón y un contador.
2. Cambia el texto del botón.
3. Agrega un segundo contador y explica qué es el "estado".

**Evidencia:** el código del componente y tu explicación de qué es el estado, en una frase.

### R3 · Tu primera ruta de API `[b]`
**Practicas:** crear un endpoint.
1. Crea `app/api/saludo/route.ts` que devuelva `{ "mensaje": "hola" }`.
2. Ábrela en el navegador: `http://localhost:3000/api/saludo`.
3. Cambia el mensaje y recarga.
4. Prueba un `GET` con parámetro: `/api/saludo?nombre=Ana` y devuélvelo.

**Evidencia:** la URL funcionando y el archivo.

### R4 · Qué es un secreto `[b]`
**Practicas:** distinguir lo público de lo privado.
1. Toma una variable de `.env.example`.
2. Crea `.env` (copiándola) con un valor inventado.
3. Corre `git status`: `.env` **no** debe aparecer.
4. Explica por qué la llave de servicio no puede ir en el navegador.

**Evidencia:** `git status` sin `.env` y tu explicación.

### R5 · Revisar el diff de tu pareja `[b]`
**Practicas:** leer código ajeno sin miedo.
1. Abre el PR de tu pareja.
2. Mira el diff y elige un archivo.
3. Haz **una** pregunta concreta: "¿por qué este `if` está aquí?".
4. Deja el comentario en el PR.

**Evidencia:** el enlace al comentario que dejaste.

### R6 · Mobile primero `[c]`
**Practicas:** diseñar para el tamaño que de verdad se usa.
1. Abre tu producto en la vista de móvil de DevTools (iPhone SE).
2. Encuentra un elemento que se rompa o se vea apretado.
3. Corrígelo con clases de Tailwind (`sm:`, `md:`, `flex-col`).
4. Compara antes y después.

**Evidencia:** dos capturas, antes y después.
