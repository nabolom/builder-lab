# Pre-work en línea · cómo subirlo a Netlify

Dos archivos: `index.html` (el formulario) y `gracias.html` (lo que ve la persona al enviar). No hay backend, no hay base de datos y no hay que instalar nada: Netlify recibe las respuestas y te las guarda.

## Subirlo (5 minutos)

1. Entra a **app.netlify.com/drop** con tu cuenta.
2. Arrastra la carpeta `sitio` completa a la zona que dice *Drag and drop your site output folder here*.
3. Netlify te da una URL tipo `https://algo-random.netlify.app`. Cámbiala en **Site configuration → Change site name** por algo como `prework-dit`.
4. Espera un minuto y abre la URL. Debe aparecer la portada verde con "Pre-work de la sesión 1".
5. Entra a **Forms** en el panel del sitio. Debe aparecer un formulario llamado **prework-s1**. Si no aparece, revisa que subiste la carpeta completa y vuelve a desplegar.

## Avisos por correo

En **Forms → prework-s1 → Settings and usage → Form notifications → Add notification → Email notification**, pon tu correo. Cada envío te llega con todos los campos, incluido el reporte del script pegado.

## Ver quién va y quién se atoró

**Forms → prework-s1** lista cada envío con fecha, nombre, equipo, usuario de GitHub, sistema, mentor, pasos completados, reporte, las tres ideas y el comentario de bloqueo.

- Clic en un envío para leerlo completo.
- **Download CSV** para tenerlo en una hoja y marcar a quién ya le contestaste.
- **Verified submissions** filtra el spam que atrape el honeypot.

Con eso armas el mensaje directo: quien trae `[ FALTA ]` en el reporte o un comentario en "¿Te atoraste?" va a la sesión de rescate del jueves.

## Antes de mandar el enlace

1. Llena el formulario tú mismo, con tus datos y un reporte de prueba, y envíalo.
2. Confirma que llega el correo y que en Netlify se ven todos los campos.
3. Abre la página en el teléfono y recórrela completa.
4. Borra tu envío de prueba en Netlify (ícono de basura en la fila).

## Límites del plan gratuito

100 envíos al mes. Con 12 personas y algún reintento no te acercas. Si alguien manda el formulario dos veces, quédate con el último: el campo de fecha lo dice.

## Qué ve la persona

Ocho pasos, en este orden: crear la cuenta de GitHub en cuatro pasos (paso 0), quién es (con el usuario de GitHub, que es lo que te permite invitarla al repo), qué plan de IA tiene, una explicación de terminal y GitHub con tres videos, el checklist de instalación con pestañas Mac y Windows, el repo y el mentor, la verificación con el campo para pegar el reporte, los tres problemas reales con su costo y si necesitan IA o una regla, y el comentario de bloqueo.

El avance se guarda en el navegador: puede cerrar la página y volver el día siguiente sin perder lo marcado. La barra de arriba muestra el porcentaje.

Si abre la página desde un enlace con `?s=windows` o `?s=mac`, arranca en esa pestaña. Sirve para mandar el enlace correcto a cada mitad del grupo.

## Cambiar el contenido

Todo está en `index.html`, con el CSS arriba y las secciones en orden. Si agregas un campo, ponle `name="algo"` dentro del `<form>`: Netlify solo guarda los campos con nombre.

## Para el pre-work de la sesión 2

Copia la carpeta, cambia el `<title>`, el texto de las secciones y el `name` del formulario a `prework-s2` (también el `<input type="hidden" name="form-name" value="prework-s2">`). Súbelo como otro sitio o como otra carpeta del mismo sitio. En Netlify aparecerán dos formularios separados.

## Privacidad

Los datos quedan en tu cuenta de Netlify. Lo que se pide es nombre, equipo, usuario de GitHub, sistema operativo, el reporte de instalación y las ideas de producto. No se piden contraseñas ni datos personales de terceros, y la regla de datos ficticios del programa aplica a las ideas igual que en el repo.
