# Manual de SolidCraft: piezas, uniones, vistas explosionadas y animaciones

Este manual explica, paso a paso y con pantallazos reales, cómo usar **SolidCraft** para:

1. Moverte por el programa.
2. Crear una pieza sencilla.
3. Unir piezas para que se muevan.
4. Hacer una **vista explosionada** (las piezas separadas, como en las instrucciones de un mueble).
5. Hacer una **animación** y guardarla como GIF.

> **De dónde sale la información.** Todos los pantallazos los hice yo mismo el 11 de diciembre de 2026 con la versión **v0.61.0** de la aplicación web (<https://app.solidcraft.io/>), en español. Los pasos están probados en el programa y contrastados con la documentación oficial (<https://docs.solidcraft.io/>). Donde algo **no** lo he podido comprobar, lo digo claramente.
>
> Este manual también está en PDF: [manual-solidcraft.pdf](manual-solidcraft.pdf).

---

## Índice

- [1. ¿Qué es SolidCraft?](#1-qué-es-solidcraft)
- [2. Abrir el programa y ponerlo en español](#2-abrir-el-programa-y-ponerlo-en-español)
- [3. Conocer la ventana](#3-conocer-la-ventana)
- [4. Moverse por el dibujo 3D](#4-moverse-por-el-dibujo-3d)
- [5. Crear tu primera pieza](#5-crear-tu-primera-pieza)
- [6. Ensamblar: unir piezas](#6-ensamblar-unir-piezas)
- [7. Vista explosionada](#7-vista-explosionada)
- [8. Animaciones (estudio de movimiento)](#8-animaciones-estudio-de-movimiento)
- [9. Guardar y exportar](#9-guardar-y-exportar)
- [10. Atajos de teclado](#10-atajos-de-teclado)
- [11. Problemas frecuentes](#11-problemas-frecuentes)
- [12. Lo que no he podido comprobar](#12-lo-que-no-he-podido-comprobar)

---

## 1. ¿Qué es SolidCraft?

SolidCraft es un programa para **dibujar piezas en 3D** en el ordenador. Es gratuito y de código abierto. Funciona en Windows, macOS, Linux y también **dentro del navegador**, sin instalar nada.

Imagina que es una caja de plastilina muy ordenada:

- Primero dibujas una forma plana (un **boceto**), como recortar una figura en cartulina.
- Después la "estiras" para darle grosor (**extruir**), y ya tienes una pieza.
- Si haces varias piezas, las puedes **unir** con bisagras, carriles, etc. Eso es un **ensamblaje**.
- Con el ensamblaje hecho puedes separarlo para ver cómo se monta (**vista explosionada**) o hacer que se mueva (**animación**).

Se llama "paramétrico" porque cada medida se puede cambiar más tarde y la pieza se rehace sola.

---

## 2. Abrir el programa y ponerlo en español

1. Abre en el navegador: <https://app.solidcraft.io/>
2. Aparece la pantalla **Iniciar**.

![Pantalla de inicio de SolidCraft en español](img/01-inicio.png)

En esta pantalla tienes tres zonas:

| Zona | Para qué sirve |
|---|---|
| **Nuevo** | Empezar un diseño vacío (**Nuevo diseño** trabaja en milímetros). |
| **Recientes** | Volver a abrir lo último que guardaste. |
| **Ejemplos** | Diseños ya hechos para practicar. En este manual usamos **Conjunto de bisagra**. |

### Cambiar el idioma

Si te sale en inglés:

1. En el menú azul de la izquierda pulsa **Preferences** (o las teclas `Ctrl` + `,`).
2. En **General**, busca **Interface language**.
3. Despliega la lista y elige **Español (España)**.
4. Pulsa **OK**.

![Lista de idiomas en Preferencias](img/02-idioma.png)

---

## 3. Conocer la ventana

Abre el ejemplo **Conjunto de bisagra** (en la pantalla Iniciar, dentro de *Ejemplos*). Verás esto:

![Ventana principal con el ejemplo de la bisagra](img/03-ventana.png)

Las partes de la ventana, de arriba abajo:

| Parte | Dónde está | Qué es (explicado fácil) |
|---|---|---|
| **Barra superior** | Arriba del todo | El menú **Archivo**, guardar, deshacer/rehacer y las pestañas de los diseños abiertos. |
| **Pestañas de herramientas** | Debajo: *Modelo, Superficie, Ensamblar, Insertar…* | Son como cajones de herramientas. Cada pestaña guarda herramientas de un tipo. |
| **Cinta de botones** | Debajo de las pestañas | Los botones de la pestaña elegida (Extruir, Revolución, Agujero…). |
| **Buscar comandos** | Arriba a la derecha | Una lupa para encontrar cualquier herramienta escribiendo su nombre. |
| **Navegador** | Panel de la izquierda | La lista de todo lo que hay en el diseño: piezas, uniones, bocetos… |
| **Zona 3D** | El centro | Donde ves y tocas la pieza. |
| **Cubo de ejes** | Arriba a la derecha (bolitas X, Y, Z) | Te dice hacia dónde miras. La **casita** vuelve a la vista de inicio. |
| **Historial** | Abajo | La lista ordenada de los pasos que has dado para construir la pieza. |

### El truco más útil: buscar comandos

Si no encuentras un botón, pulsa en **Buscar comandos** (o la tecla `S`) y escribe parte del nombre. El programa te dice además **en qué pestaña está**.

![Buscador de comandos con el texto "explo"](img/05-buscar-comando.png)

En la imagen, al escribir `explo` aparece **Vista explosionada** y debajo pone `ENSAMBLAR > MOVIMIENTO`: ahí es donde vive ese botón.

---

## 4. Moverse por el dibujo 3D

Según la documentación oficial, con el ratón (ajuste por defecto):

| Quiero… | Hago… |
|---|---|
| **Girar** la vista (orbitar) | Arrastrar con el **botón derecho** |
| **Desplazar** la vista | Arrastrar con el **botón central** (la rueda pulsada) |
| **Acercar / alejar** | Girar la **rueda** |
| Volver a la vista inicial | Pulsar la **casita** o la tecla `Inicio` |
| Encuadrar todo | Tecla `Fin` |

> He comprobado yo mismo el desplazamiento con el botón central, el zoom con la rueda y la casita. El giro con el botón derecho lo tomo de la documentación.

Si vienes de otro programa, en **Configuración → Navegación** hay ajustes de ratón preparados (por ejemplo estilo SolidWorks u Onshape).

---

## 5. Crear tu primera pieza

Vamos a hacer un bloque rectangular. Son tres pasos: **boceto → rectángulo → extruir**.

### Paso 1. Empezar un boceto

1. **Archivo → Nuevo diseño** (`Ctrl` + `N`).
2. En la pestaña **Modelo**, pulsa **Nuevo boceto**.
3. Sale el cuadro **Crear boceto**, que te pide un plano. Un plano es como elegir en qué pared o en qué suelo vas a dibujar.
4. Haz clic en uno de los planos naranjas del centro (yo elegí el horizontal, el "suelo").

![Cuadro Crear boceto pidiendo un plano](img/18-crear-boceto.png)

### Paso 2. Dibujar el rectángulo

Al elegir el plano, la pestaña cambia a **Boceto** (en verde) y la vista se pone de frente, como una hoja de papel.

![Modo boceto recién abierto](img/19-modo-boceto.png)

1. Pulsa **Rectáng…** (o la tecla `R`).
2. Haz clic en una esquina.
3. Haz clic en la esquina contraria.
4. Pulsa `Esc` para soltar la herramienta.

![Rectángulo dibujado en el boceto](img/20-rectangulo.png)

Fíjate en el panel de la derecha: pone **"Quedan 4 grados de libertad"**. Significa que el rectángulo aún se puede mover o cambiar de tamaño porque no le has puesto medidas. Con **Cota** (tecla `D`) le pones medidas fijas.

5. Pulsa **Finalizar boceto** (la marca ✓ arriba a la derecha).

### Paso 3. Extruir (darle grosor)

1. En la pestaña **Modelo**, pulsa **Extruir** (tecla `E`).
2. El programa coge solo el rectángulo como **perfil**.
3. En **Distancia** escribe el grosor (por defecto, 10 mm).
4. Pulsa **Hecho**.

![Cuadro Extruir con la vista previa del bloque](img/21-extruir.png)

El bloque azul es la **vista previa**: te enseña cómo quedará antes de aceptar.

| Opción del cuadro | Qué hace |
|---|---|
| **Dirección** | Hacia un lado, o hacia los dos. |
| **Distancia** | Cuánto grosor le das. |
| **Operación** | *Nuevo cuerpo* crea una pieza nueva. Otras opciones sirven para añadir o quitar material a una pieza que ya existe. |
| **Invertir dirección** | Estira hacia el lado contrario. |

---

## 6. Ensamblar: unir piezas

Para animar algo necesitas **varias piezas** y **uniones** entre ellas. Una unión es la regla que dice cómo puede moverse una pieza respecto a otra.

Vuelve al ejemplo **Conjunto de bisagra** y abre la pestaña **Ensamblar**:

![Pestaña Ensamblar](img/04-pestana-ensamblar.png)

En el **Navegador** de la izquierda verás:

- **Leaf A:1** y **Leaf B:1**: las dos hojas de la bisagra (en el ejemplo los nombres vienen en inglés; *leaf* = hoja). Cada una es un **componente**.
- **Uniones → Hinge**: la unión de tipo bisagra que las conecta.

### Los grupos de botones de Ensamblar

| Grupo | Botones | Para qué |
|---|---|---|
| **Modo Ensamblaje** | Iniciar | Entra en un modo especial para colocar piezas arrastrándolas. |
| **Componentes** | Nuevo comp., Desde cuerpos, Insertar, Piezas | Crear o traer piezas. |
| **Uniones** | Unión, Tal como se construyó, Origen de unión, Grupo rígido | Conectar piezas. |
| **Posición** | Mover, Fijar, Capturar pos., Revertir pos. | Colocar piezas y guardar dónde están. |
| **Movimiento** | Accionar uniones, Vínculo de movimiento, Estudio de movimiento, Trayectoria de movimiento | Mover y animar. |
| **Contacto** | Conjuntos de contacto, Contacto | Que las piezas choquen en vez de atravesarse. |

### Crear una unión

Pulsa **Unión** (tecla `J`):

![Cuadro Unión](img/16-union-dialogo.png)

1. **Componente 1**: haz clic en un punto de la primera pieza (una cara, un borde, un círculo…).
2. **Componente 2**: haz clic en el punto de la segunda pieza que debe coincidir con el primero.
3. **Tipo**: elige cómo se puede mover.
4. Pulsa **Aceptar**.

Tipos de unión, según la documentación oficial:

| Tipo | Cómo se mueve | Ejemplo de la vida real |
|---|---|---|
| **Rígida** | No se mueve nada | Dos piezas pegadas con pegamento |
| **Revolución** | Gira sobre un eje | Una bisagra, una rueda |
| **Deslizante** | Se desliza en línea recta | Un cajón |
| **Cilíndrica** | Gira y se desliza a la vez | Un pasador que entra y gira |
| **Pasador-ranura** | Gira y se mueve por una ranura | Un pestillo |
| **Plana** | Se desliza sobre una superficie | Un vaso sobre la mesa |
| **Esférica (bola)** | Gira en todas direcciones | El hombro, una rótula |

### Probar una unión: Accionar uniones

**Accionar uniones** sirve para mover una unión a mano y ver que funciona.

![Cuadro Accionar uniones](img/10-accionar-uniones.png)

- **Unión**: cuál quieres mover (aquí, `Hinge (Revolución)`).
- **Ángulo**: escribe los grados o mueve el deslizador. En el ejemplo va de 0° a 180° (sus límites).
- **Mostrar fantasma**: opción del cuadro que viene marcada.

### Capturar posición (¡importante!)

Cuando mueves una pieza, el programa quiere saber si esa nueva posición es "la buena". Si no se lo has dicho, antes de la siguiente herramienta te pregunta:

![Aviso Capturar posición](img/07-capturar-posicion.png)

- **Capturar posición**: "sí, quédate con la posición nueva".
- **Revertir**: "no, devuélvela a donde estaba".
- **Cancelar**: no hagas nada.

A mí me salió justo al pedir la vista explosionada, porque el ejemplo de la bisagra viene con la hoja movida a 60°.

---

## 7. Vista explosionada

Una **vista explosionada** separa las piezas para que se vea cómo encajan, igual que los dibujos de las instrucciones de un mueble o de un juguete. Las piezas no se rompen ni se cambian: solo se **muestran** separadas.

### Paso 1. Encontrar el botón

Está escondido en un desplegable. En la pestaña **Ensamblar**, pulsa la palabra **Movimiento ▾** (debajo de los botones) y elige **Vista explosionada**:

![Menú Movimiento desplegado con Vista explosionada](img/06-menu-movimiento.png)

También puedes usar **Buscar comandos** y escribir `explo`.

### Paso 2. Ajustar la separación

Sale el cuadro **Vista explosionada** y las piezas ya se separan un poco:

![Cuadro Vista explosionada con el valor 1.00](img/08-vista-explosionada-dialogo.png)

- **Nombre**: cómo se va a llamar esta vista (por defecto, `Exploded View1`).
- **Explosionar**: el deslizador que decide **cuánto** se separan. Empieza en `1.00`.

Mueve el deslizador a la derecha para separar más. Aquí está en `1.85`:

![Vista explosionada con el valor 1.85](img/09-vista-explosionada-separada.png)

### Paso 3. Aceptar

Pulsa **Aceptar** y la vista queda guardada con ese nombre.

### ¿Cómo decide el programa hacia dónde van las piezas?

Según la documentación, la explosión es **automática**: el programa calcula el punto central de todas las piezas y empuja cada una **hacia fuera**, alejándola de ese centro. El número de *Explosionar* multiplica esa distancia. Necesita **al menos dos piezas** (con una sola no hay nada que separar).

Piensa en un grupo de niños cogidos de la mano en corro: si todos dan un paso atrás, el corro se hace más grande pero cada uno sigue en su dirección. Eso hace el deslizador.

### Volver a ver el conjunto montado

Con **Buscar comandos**, ejecuta **Mostrar vista explosionada**. Al hacerlo yo, las piezas volvieron a su sitio montado.

### Cosas que debes saber

- Mientras se muestra una vista explosionada, **no puedes arrastrar** las piezas que esa vista ha movido. La documentación dice que primero hay que quitar la vista.
- La vista explosionada **no cambia** el diseño: las posiciones reales de las piezas se conservan.
- Si tu ensamblaje tiene un subconjunto enlazado desde otro archivo, la vista lo mueve **entero**, como un bloque (según la documentación).

---

## 8. Animaciones (estudio de movimiento)

En SolidCraft una animación se llama **Estudio de movimiento**. Funciona como un cuento con viñetas:

- La animación tiene **pasos** (por defecto, 100). Son como las páginas de un cuaderno de dibujos animados.
- Tú solo dices cómo está la pieza en algunos pasos importantes. Esos son los **fotogramas clave**.
- El programa rellena solo todo lo de en medio.

Ejemplo que vamos a hacer: la bisagra empieza en **0°** (paso 0) y termina en **90°** (paso 100).

### Paso 1. Abrir el estudio

En **Ensamblar**, pulsa **Estudio de movimiento**:

![Cuadro Estudio de movimiento recién abierto](img/11-estudio-movimiento-dialogo.png)

| Campo | Qué es |
|---|---|
| **Nombre** | El nombre de la animación (`Motion Study1`). |
| **Pasos** | Cuántos pasos dura. Más pasos = movimiento más suave. |
| **Reproducción** | Los botones de ir al principio, atrás, **reproducir ▶**, adelante e ir al final. |
| **Bucle** | Si está marcado, al terminar vuelve a empezar. |
| **1×** | La velocidad de reproducción. |
| **Paso** | Un deslizador para ir a mano a cualquier momento de la animación. |
| **Comprobar colisiones** | Reproduce el estudio y avisa de qué piezas se atraviesan. |
| **Graficar** | Dibuja una gráfica del movimiento. |
| **Añadir clave** | Añade una **pista** para animar una unión. |

> Los campos **Punto**, **Componentes** y **Contra** son para el análisis (gráficas y colisiones). Para una animación sencilla los puedes dejar vacíos.

### Paso 2. Añadir una pista

Pulsa **Añadir clave**. Aparece **Pista 1**:

![Pista 1 añadida al estudio](img/12-estudio-pista.png)

- **Unión**: qué unión va a moverse en esta pista (`Hinge`).
- **Teclas**: una línea de tiempo pequeñita. Cada **rombo** es un fotograma clave. De momento hay uno, en el paso 0.
- **Valor**: cuánto vale la unión en ese fotograma clave (`0 deg` = 0 grados).

Una **pista** es como un renglón de una partitura: cada unión que quieras mover tiene su propio renglón.

### Paso 3. Poner el fotograma clave final

1. Arrastra el deslizador **Paso** hasta el final (pondrá `100 / 100`).
2. Pulsa **Insertar fotograma clave aquí**. Aparece un segundo rombo al final de **Teclas**.
3. En **Valor** escribe `90` y pulsa la tecla `Tab`.

![Dos fotogramas clave: 0° en el paso 0 y 90° en el paso 100](img/13-estudio-fotogramas-clave.png)

Ahora la hoja de la bisagra está de pie (90°) en el último paso.

> **Consejo:** el cuadro es grande y tapa el modelo. Antes de abrirlo, o con el cuadro abierto, desplaza la vista (botón central) y aleja el zoom (rueda) para dejar la pieza a la izquierda, como en la imagen.

### Paso 4. Reproducir

Pulsa **▶**. El botón cambia a un cuadrado (**parar**) y el contador de **Paso** va subiendo mientras la hoja se levanta:

![Estudio reproduciéndose, en el paso 90 de 100](img/14-estudio-reproduciendo.png)

Pulsa el cuadrado para parar.

### Paso 5. Exportar la animación a GIF

Pulsa **Exportar animación…** (abajo, dentro del mismo cuadro):

![Botón Exportar animación](img/15-exportar-animacion.png)

El navegador descarga un archivo llamado como el estudio: `Motion Study1.gif`. No hay que haber pulsado *Aceptar* antes: cuentan los fotogramas clave que haya en el cuadro en ese momento.

Este es el GIF real que me descargó el programa (800 × 500 píxeles, 101 fotogramas):

![Animación exportada: la bisagra se abre de 0° a 90°](img/15-animacion-bisagra.gif)

Datos de la documentación oficial sobre la exportación:

- La **aplicación web solo guarda GIF**. (La versión de escritorio y la de línea de comandos también pueden guardar los fotogramas como imágenes PNG sueltas, para montar un vídeo con otro programa.)
- El tamaño por defecto es **800 × 500** píxeles.
- Por defecto hay **un fotograma por cada paso** del estudio.
- El GIF se repite en bucle.

### Paso 6. Guardar el estudio

Pulsa **Aceptar** para que el estudio quede guardado en el diseño. Más adelante, el campo **Estudio** del mismo cuadro permite abrir un estudio guardado para cambiarlo (según la documentación).

### Animaciones más completas

- **Más movimientos en la misma unión:** ve a otro paso (por ejemplo, el 50), pulsa **Insertar fotograma clave aquí** y pon otro valor. Con 0° → 90° → 0° la bisagra se abre y se cierra.
- **Varias uniones a la vez:** pulsa **Añadir clave** otra vez para crear **Pista 2** y elige otra unión.
- **Quitar un fotograma clave:** colócate en él y pulsa **Eliminar fotograma clave**.
- **Borrar una pista:** el icono de la **papelera** roja a la derecha del nombre de la pista.

### Animar una vista explosionada

La documentación explica que una vista explosionada **también se puede animar**: las piezas se separan a ritmo constante desde la posición montada (41 fotogramas por defecto, u 81 si además vuelven a juntarse). Pero lo describe como una orden para **scripts, línea de comandos y asistentes de IA** (`motion.export_animation` con el nombre de la vista).

En la ventana del programa **no encontré** un botón para exportar ese GIF de la explosión. Alternativa manual que sí funciona: abre **Vista explosionada**, mueve el deslizador poco a poco y haz capturas de pantalla.

---

## 9. Guardar y exportar

### Guardar

- **Archivo → Guardar** (`Ctrl` + `S`). Los diseños de SolidCraft son archivos `.sc`.
- En el navegador, los diseños se guardan en un **almacén privado del propio navegador**. Si borras los datos del navegador o cambias de ordenador, no los verás.
- Para tener una copia segura en tu ordenador, usa **Archivo → Descargar diseño**.

### Exportar a otros formatos

**Archivo → Exportar** abre este submenú:

![Menú Archivo con el submenú Exportar](img/17-menu-exportar.png)

| Opción | Para qué sirve (orientativo) |
|---|---|
| **CAD y 2D** | Llevar la pieza a otros programas de diseño (por ejemplo STEP) o sacar planos. |
| **Malla** | Formatos de triángulos, los habituales para impresión 3D. |
| **Escena** | Formatos de escena 3D para visualizar. |
| **Simulación y robótica** | Formatos para simuladores de robots (la documentación menciona URDF). |
| **Diseño como JSON…** | El diseño como texto, para programas. |

Justo debajo está **Enviar al laminador**, para mandar la pieza al programa de impresión 3D.

> No he abierto cada submenú, así que la columna "para qué sirve" resume lo que dice la web oficial sobre formatos, no una lista exacta de lo que ofrece cada opción.

---

## 10. Atajos de teclado

Son los que vienen por defecto (documentación oficial). Se cambian en **Archivo → Atajos de teclado**.

**Dibujar (boceto)**

| Tecla | Herramienta |
|---|---|
| `L` | Línea |
| `R` | Rectángulo |
| `C` | Círculo |
| `D` | Cota (medida) |
| `X` | Línea de construcción |
| `O` | Desfase |
| `T` | Recortar |
| `P` | Proyectar |

**Modelar y ensamblar**

| Tecla | Herramienta |
|---|---|
| `E` | Extruir |
| `Q` | Pulsar/tirar |
| `F` | Redondeo |
| `H` | Agujero |
| `M` | Mover/Copiar |
| `J` | Unión |
| `I` | Medir |
| `A` | Apariencia |
| `S` | Buscar comandos |

**Archivo y vistas**

| Tecla | Acción |
|---|---|
| `Ctrl` + `N` | Nuevo diseño |
| `Ctrl` + `O` | Abrir |
| `Ctrl` + `S` | Guardar |
| `Ctrl` + `Z` | Deshacer |
| `Ctrl` + `Y` | Rehacer |
| `Ctrl` + `1` … `6` | Vistas frontal, trasera, izquierda, derecha, superior, inferior |
| `Ctrl` + `7` | Vista isométrica |
| `Inicio` | Vista de inicio |
| `Fin` | Encuadrar todo |

---

## 11. Problemas frecuentes

| Me pasa esto | Por qué | Solución |
|---|---|---|
| No encuentro **Vista explosionada** | Está dentro del desplegable **Movimiento ▾** | Pulsa la palabra *Movimiento* bajo los botones, o usa **Buscar comandos**. |
| Me sale el aviso **Capturar posición** | Moviste una pieza y no dijiste si te la quedabas | Pulsa **Capturar posición** (quedártela) o **Revertir** (deshacerla). |
| No puedo arrastrar una pieza | Hay una vista explosionada mostrada | Vuelve primero al conjunto montado. |
| Muevo una unión y no se mueve nada | Ninguna pieza de la cadena está sujeta | **Fija** una pieza (botón **Fijar**) para que las demás se muevan respecto a ella. |
| El cuadro de **Estudio de movimiento** tapa la pieza | El cuadro es ancho | Desplaza y aleja la vista para dejar la pieza a la izquierda. |
| En el GIF la pieza sale pequeña | El GIF encuadra una zona amplia | A mí me salió pequeña aunque acerqué la vista. Puedes recortar el GIF después con otro programa. |
| No veo mis diseños en otro ordenador | En la web se guardan en el navegador | Usa **Archivo → Descargar diseño** y lleva el archivo `.sc`. |

---

## 12. Lo que no he podido comprobar

Para que sepas hasta dónde llega lo probado:

- **Exportar la explosión como GIF desde la ventana.** Existe como orden para scripts; no encontré el botón.
- **Volver a mostrar una vista explosionada ya guardada.** *Mostrar vista explosionada* me devolvió el conjunto montado, pero no logré que volviera a enseñar la vista guardada. Para verla de nuevo abrí otra vez el cuadro **Vista explosionada**.
- **Mover las piezas de la explosión una a una.** La documentación dice que se puede dar un desplazamiento distinto a cada pieza mediante órdenes; en el cuadro de la ventana solo vi el deslizador automático.
- **Girar la vista con el botón derecho** y los **atajos de teclado**: vienen de la documentación oficial.
- **Versión de escritorio.** Todo está hecho en la versión web; la de escritorio debería ser igual, pero no la he abierto.

SolidCraft cambia rápido (está en la versión 0.61). Si un botón no está donde dice este manual, usa **Buscar comandos**.

### Fuentes

- Aplicación web: <https://app.solidcraft.io/>
- Documentación — recorrido por la ventana: <https://docs.solidcraft.io/guide/ui-tour.html>
- Documentación — componentes y uniones (explosionados y estudios de movimiento): <https://docs.solidcraft.io/guide/assemblies.html>
- Documentación — atajos de teclado: <https://docs.solidcraft.io/guide/shortcuts.html>
- Documentación — primeros pasos (versión web y guardado): <https://docs.solidcraft.io/guide/getting-started.html>
- Referencia de comandos: <https://docs.solidcraft.io/reference/commands.html>
