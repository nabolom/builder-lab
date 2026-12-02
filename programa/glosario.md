# Glosario · en lenguaje de la vida diaria

> El mentor define cada término la primera vez que aparece. Este glosario es la referencia común
> para el grupo: si alguien dice una palabra y no todos la entienden, se apunta aquí.

## Terminal y archivos

| Término | Qué es, en llano |
|---|---|
| **Terminal** | Una ventana donde le pides cosas a la computadora escribiendo, en lugar de hacer clic. |
| **Comando** | Una instrucción escrita. `ls` significa "muéstrame qué hay aquí". |
| **Ruta** | La dirección de una carpeta o archivo. En Mac: `/Users/leon/…`. En Windows: `C:\Users\leon\…`. |
| **`cd`** | "Entra a esta carpeta". |
| **`ls` / `dir`** | "Muéstrame qué hay aquí". |
| **Script** | Una receta de comandos guardada en un archivo, para no escribirlos cada vez. |
| **PowerShell** | La terminal de Windows. Los comandos se escriben distinto que en Mac. |

## Git y GitHub

| Término | Qué es, en llano |
|---|---|
| **Git** | El historial de versiones de tu trabajo, como "control de cambios" pero infinito y por línea. |
| **Repositorio (repo)** | La carpeta del proyecto que Git vigila. |
| **Commit** | Una foto del trabajo con una nota: qué cambió y por qué. |
| **Rama (branch)** | Una copia paralela del proyecto para experimentar sin tocar la versión oficial. |
| **`main`** | La rama oficial: lo que todos ven. |
| **Merge** | Unir una rama con `main`. |
| **Pull request (PR)** | Pedirle a alguien que revise tu cambio antes de unirlo. |
| **Push / pull** | Subir tus commits a GitHub / traer los de otros a tu laptop. |
| **Diff** | La diferencia entre lo que estaba y lo que quieres cambiar. |
| **Clonar** | Copiar un repositorio a tu laptop. |

## Producto

| Término | Qué es, en llano |
|---|---|
| **PRD** | El documento de una página que dice qué se construye, para quién y qué NO se construye. |
| **Historia de usuario** | Una función contada como "como <quién>, quiero <qué> para <para qué>". |
| **Criterio de aceptación** | Cómo se sabe que la historia está bien hecha. |
| **Supuesto riesgoso** | La creencia que, si es falsa, tira todo el producto. |
| **Alcance / fuera de alcance** | Lo que sí entra y lo que explícitamente no. |
| **Métrica de éxito** | El número que diría si el producto sirve. |

## Cómo funciona una app web

| Término | Qué es, en llano |
|---|---|
| **Frontend** | Lo que el usuario ve y toca: pantallas, botones, textos. |
| **Backend** | Lo que pasa detrás: reglas, cálculos, permisos. |
| **API** | La ventanilla por donde el frontend le pide cosas al backend. |
| **Endpoint** | Una ventanilla específica de la API: una ruta con una función. |
| **JSON** | El formato en que se mandan los datos: llaves y valores entre llaves `{}`. |
| **Base de datos** | Las tablas donde vive la información, como hojas de cálculo conectadas. |
| **Login / autenticación** | Comprobar que eres quien dices ser. |
| **Autorización** | Qué puedes hacer una vez que entraste. |
| **Row Level Security (RLS)** | Regla que dice "cada quien solo ve sus propias filas". |
| **Variable de entorno** | Un valor guardado fuera del código (como una llave), que cambia según dónde corra. |
| **Secreto / llave** | Una contraseña de máquina. Nunca va en el código ni en un commit. |
| **Deploy / desplegar** | Publicar el producto para que cualquiera lo abra en una URL. |
| **Preview** | Una versión de prueba publicada por cada pull request. |
| **Rollback** | Regresar a la versión anterior cuando algo se rompe. |

## IA

| Término | Qué es, en llano |
|---|---|
| **Prompt** | La instrucción que le das al modelo. |
| **Prompt de sistema** | Las reglas permanentes del modelo: quién es y cómo debe responder. |
| **Token** | Un pedazo de texto (más o menos ¾ de palabra). Se paga por token. |
| **Costo por token** | Lo que cuesta cada llamada. Mil llamadas dejan de ser gratis. |
| **Agente** | Un modelo que responde y además usa herramientas: corre comandos, lee archivos y revisa el resultado. |

## Operación

| Término | Qué es, en llano |
|---|---|
| **Log** | El diario de lo que pasó en el sistema. |
| **Sentry** | La herramienta que te avisa cuando algo se rompe. |
| **PostHog** | La herramienta que registra qué hacen los usuarios. |
| **Evento** | Una acción registrada: "abrió el informe", "generó el resumen". |
| **Embudo** | La secuencia de pasos y dónde se cae la gente. |
| **Demo Day** | La última sesión: cada persona presenta su producto en 6 minutos, con el equipo como público. |
## Problema y decisión
| Término | Qué es, en llano |
|---|---|
| **Problema real** | Algo que le pasa a una persona con nombre, con frecuencia y con un costo que se puede medir. |
| **Dueño del problema** | La persona que lo sufre y que diría si el producto sirve. |
| **Línea base** | El número de hoy, antes de que exista el producto. Sin línea base no hay con qué comparar. |
| **Regla** | Código con condiciones que resuelve una tarea con pasos fijos: fechas, validaciones, cálculos. |
| **Híbrido** | La IA propone y la regla valida antes de mostrar el resultado. |
| **Repo privado** | El repositorio de tu producto: solo lo ven tú y quien invites. |
| **Copia de prueba** | Datos parecidos a los reales, pero inventados, para desarrollar sin exponer a nadie. |
