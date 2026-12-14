# Manual de MitCad: vistas explosionadas y animaciones

Este manual explica cómo usar **MitCad** para:

1. Unir piezas para que se muevan.
2. Hacer una **vista explosionada** (las piezas separadas, como en las instrucciones de un mueble).
3. Hacer **animaciones** y guardarlas como vídeo.

> **Aviso importante: este manual no tiene pantallazos y no está probado en el programa.**
> MitCad es un programa de escritorio (no funciona en el navegador) y no pude instalarlo en el ordenador desde el que trabajo. Todo lo que pone aquí sale de dos fuentes oficiales, leídas el 14 de diciembre de 2026 en la versión **0.89.0**:
>
> - La **guía de usuario oficial** (`docs/user-guide.md` del repositorio de MitCad).
> - El **archivo de traducción al español** del propio programa (`mitcad_es.ts`), de donde saco los nombres de menús y botones en español.
>
> Los nombres en español pueden variar un poco en tu pantalla, porque una misma palabra inglesa a veces se traduce distinto según el sitio. Por eso pongo siempre el nombre en inglés entre paréntesis. Si no encuentras algo, pulsa la tecla `S` (buscador de comandos) y escribe su nombre.

---

## Índice

- [1. ¿Qué es MitCad?](#1-qué-es-mitcad)
- [2. Instalarlo y ponerlo en español](#2-instalarlo-y-ponerlo-en-español)
- [3. La ventana y cómo moverse](#3-la-ventana-y-cómo-moverse)
- [4. Crear una pieza en un minuto](#4-crear-una-pieza-en-un-minuto)
- [5. Ensamblar: componentes y uniones](#5-ensamblar-componentes-y-uniones)
- [6. Vista explosionada](#6-vista-explosionada)
- [7. Animaciones](#7-animaciones)
- [8. Guardar la animación como vídeo](#8-guardar-la-animación-como-vídeo)
- [9. Diferencias con SolidCraft](#9-diferencias-con-solidcraft)
- [10. Problemas frecuentes](#10-problemas-frecuentes)
- [11. Lo que no está comprobado](#11-lo-que-no-está-comprobado)

---

## 1. ¿Qué es MitCad?

MitCad es un programa gratuito y de código abierto para **dibujar piezas en 3D**. Funciona en Windows, Linux y macOS (en Mac necesita un procesador Apple Silicon y macOS 14.4 o más nuevo). No pide cuenta de usuario.

Funciona igual que otros programas de este tipo:

- Dibujas una forma plana (**boceto**).
- La estiras para darle grosor (**extrusión**) y ya tienes una pieza.
- Juntas varias piezas con **uniones** (bisagras, carriles…). Eso es un **ensamblaje**.
- Con el ensamblaje puedes separarlo para enseñar cómo se monta (**vista explosionada**) o hacer que se mueva (**animación**).

Se llama "paramétrico" porque puedes cambiar una medida más tarde y la pieza se rehace sola.

---

## 2. Instalarlo y ponerlo en español

### Descargar

La web es <https://mitcad.org/> y las descargas están en la página de versiones de GitHub: <https://github.com/mitcad/Mitcad/releases>

| Tu ordenador | Archivo que descargas |
|---|---|
| Windows | `mitcad-<versión>-windows-x64.exe` (instalador) o el `.zip` portátil |
| Linux | `Mitcad-<versión>-x86_64.AppImage` |
| Mac | `Mitcad-<versión>-macos-arm64.dmg` |

### Idioma

MitCad tiene traducción al español. El idioma se elige en **Preferencias › General › Idioma** (*Preferences › General › Language*). La opción **Automático** usa el idioma de tu sistema si MitCad lo tiene.

---

## 3. La ventana y cómo moverse

Según la guía oficial, la ventana tiene cuatro zonas:

| Zona | Dónde está | Para qué sirve |
|---|---|---|
| **Barra de herramientas** | Arriba | Las pestañas con los botones (Sólido, Ensamblaje…). |
| **Navegador** (*Browser*) | Izquierda | La lista de todo lo que hay en el diseño: piezas, uniones, vistas explosionadas, estudios de movimiento… |
| **Línea de tiempo** (*Timeline*) | Abajo | Los pasos que has dado, en orden. |
| **Panel de comandos** | Derecha | Las opciones de la herramienta que estés usando. |

Además, en la esquina superior derecha de la zona 3D hay un **cubo de orientación** que te dice hacia dónde miras.

### Moverse con el ratón (ajuste por defecto)

| Quiero… | Hago… |
|---|---|
| **Desplazar** la vista | Arrastrar con el **botón central** (la rueda pulsada) |
| **Girar** la vista (orbitar) | `Mayús` + arrastrar con el **botón central** |
| **Acercar / alejar** | Girar la **rueda** |

Si prefieres otra forma (por ejemplo, girar con el botón derecho), se cambia en **Herramientas › Preferencias**, página **Navegación**, opción **Asignación del ratón** (*Mouse mapping*).

### El buscador de comandos

Pulsa la tecla **`S`** y escribe el nombre de cualquier herramienta. Funciona desde cualquier pestaña. Es la forma más rápida de encontrar algo.

---

## 4. Crear una pieza en un minuto

Este es el "inicio rápido" de la guía oficial. Hace un bloque de 40 × 25 × 20 mm.

1. Pulsa **Crear boceto** (*Create Sketch*, `Alt` + `S`) y haz clic en el plano **XY**. La vista se pone de frente, como una hoja de papel.
2. Pulsa **`R`** (rectángulo de 2 puntos). Haz clic en el origen para la primera esquina. Escribe `40`, pulsa `Tab`, escribe `25` y pulsa `Intro`.
3. Pulsa **`Ctrl` + `Intro`** para terminar el boceto.
4. Pulsa **`E`** (extrusión). Coge solo el último perfil. Escribe `20` y pulsa `Intro`.

Para cambiar algo después, haz **doble clic** en ese paso en la línea de tiempo. Para deshacer, `Ctrl` + `Z`.

---

## 5. Ensamblar: componentes y uniones

Para animar o explosionar necesitas **varias piezas** (en MitCad se llaman **componentes**) y, para animar, **uniones** entre ellas.

### Dónde están las herramientas

Las herramientas de ensamblar (grupo **Ensamblar**, *Assemble*) están en dos sitios, y son las mismas:

- En la pestaña **Sólido** (*Solid*), después del grupo *Modificar*: ahí tienes los botones **Nuevo componente**, **Unión** y **Restricción**; el resto está en su menú.
- En la pestaña **Ensamblaje** (*Assembly*): casi todas son botones, y tiene además un grupo para **insertar** componentes.

### Las herramientas principales

| En español | En inglés | Qué hace |
|---|---|---|
| **Nuevo componente** | New Component | Crea una pieza nueva dentro del diseño. |
| **Unión** (tecla `J`) | Joint | Conecta dos piezas y dice cómo pueden moverse. |
| **Unión en posición actual** | As-Built Joint | Une dos piezas tal como están colocadas ahora, sin moverlas. |
| **Grupo rígido** | Rigid Group | Pega varias piezas para que se muevan como una sola. |
| **Accionar unión** | Drive Joint | Mueve una unión a un valor que tú eliges. |
| **Animar unión** | Animate Joint | Hace que la unión se mueva sola, de un lado a otro. |
| **Conjunto de contacto** | Contact Set | Hace que las piezas choquen en vez de atravesarse. |
| **Estudio de movimiento…** | Motion Study… | Crea una animación con varios movimientos. |
| **Explosionar…** | Explode… | Crea una vista explosionada. |

### Cómo se hace una unión

Una **Unión** tiene un **origen A** y un **origen B**: son los dos puntos que se van a juntar.

1. Pulsa **Unión** (`J`).
2. Haz clic en un punto de la primera pieza (origen A). Esa pieza se vuelve transparente para que puedas ver lo que hay detrás.
3. Haz clic en un punto de la segunda pieza (origen B). La vista previa enseña la pieza A ya colocada donde la unión la pone.
4. Elige el tipo de unión y acepta.

Mientras eliges un punto, MitCad te enseña con un anillo de rayas y una flecha dónde caerá: el centro de un círculo, el centro de una cara, el punto medio de un borde o una esquina.

Los tipos de unión que aparecen en el programa:

| Tipo | En inglés | Cómo se mueve | Ejemplo |
|---|---|---|---|
| **Rígida** | Rigid | No se mueve | Dos piezas pegadas |
| **De revolución** | Revolute | Gira sobre un eje | Una bisagra |
| **Deslizante** | Slider | Se desliza en línea recta | Un cajón |
| **Cilíndrica** | Cylindrical | Gira y se desliza | Un pasador |
| **Pasador-ranura** | Pin-Slot | Gira y se mueve por una ranura | Un pestillo |
| **Plana** | Planar | Se desliza sobre una superficie | Un vaso sobre la mesa |
| **Bola** | Ball | Gira en todas direcciones | Una rótula |

### Probar la unión

- **Arrastrar:** una pieza que sus uniones dejan libre se puede arrastrar con el botón izquierdo. Solo se mueve como la unión permite.
- **Accionar unión** (*Drive Joint*): selecciona la unión, escribe el **Ángulo** o la **Distancia**, o arrastra el anillo o la flecha que aparece sobre la unión. Si la unión tiene límites, se para en ellos.

---

## 6. Vista explosionada

Una **vista explosionada** enseña el ensamblaje desmontado. Separa las piezas **por pasos** y dibuja unas **líneas de rastro** (rayitas finas) que indican de dónde ha salido cada pieza.

**Nunca cambia el diseño**: las piezas siguen estando donde sus uniones las ponen. La vista se guarda dentro del diseño.

### Paso 1. Abrir el panel

Ve a **Ensamblar › Explosionar…** (*Assemble › Explode…*). Se abre el panel **Explosionar** al lado de la ventana.

### Paso 2. Explosión automática

Pulsa **Explosión automática** (*Auto Explode*). MitCad crea una vista llamada `Explode1` con **un paso por cada componente**.

¿Cómo decide hacia dónde va cada pieza?

- Cada pieza se aleja del centro del ensamblaje una distancia igual a **su propio tamaño multiplicado por el Factor**. Si subes el **Factor**, todo se separa más.
- Si la pieza tiene una unión deslizante o cilíndrica, sale **a lo largo de ese deslizamiento** (como un tornillo que sale recto de su agujero).
- Si no, sale por la dirección principal (X, Y o Z) que va del centro hasta la pieza.
- Primero salen las piezas de fuera y al final las de dentro.

Piensa en desmontar un juguete: primero quitas la carcasa, luego lo de dentro. MitCad sigue ese mismo orden.

### Paso 3. Añadir pasos a mano

Si quieres mover algo a tu gusto, pulsa **Agregar paso** (*Add Step*):

1. Elige los componentes, en el Navegador o en la vista 3D.
2. Muévelos de una de estas formas:
   - Arrastra la **flecha** para moverlos a lo largo de la **Dirección**.
   - Arrastra el **anillo** para girarlos alrededor del **Eje**.
   - O escribe la **Distancia** y el **Ángulo**.
3. Ajusta las opciones del paso y pulsa **Aceptar**.

| Opción | En inglés | Qué es |
|---|---|---|
| **Dirección / Eje** | Direction / Axis | X, Y o Z del ensamblaje, o **Geometría designada** (*Picked Geometry*): un borde, un eje, una cara o un plano que tú señalas. |
| **Distancia / Ángulo** | Distance / Angle | Cuánto se mueve o gira. Admite fórmulas con parámetros, por ejemplo `2 * gap`. |
| **Líneas de rastro** | Trail Lines | Dibuja las rayitas que unen la pieza con su sitio original. |
| **Tiempo** | Time | Cuántos segundos dura este paso en la animación. |

Si eliges *Geometría designada*, el paso recuerda ese borde o cara. Si más tarde cambias el diseño y el borde gira, el paso se mueve con él.

### Paso 4. Ordenar y corregir pasos

- **Doble clic** en un paso para editarlo.
- **Arriba** y **Abajo** (*Up*, *Down*) para cambiar el orden.
- También puedes quitar un paso.

Cada paso empieza donde lo dejaron los anteriores. Si una pieza se mueve en dos pasos, acaba en la suma de los dos.

### Paso 5. Ver la explosión en movimiento

En el mismo panel:

| Botón | En inglés | Qué hace |
|---|---|---|
| **Reproducir** | Play | Pasa del conjunto montado al explosionado, paso a paso. |
| **Reproducir hacia atrás** | Play Back | Lo vuelve a montar. |
| **Paso anterior / Paso siguiente** | Previous Step / Next Step | Avanza o retrocede un solo paso. |
| El **deslizador** | — | Va a cualquier momento. |

### Mostrar y ocultar la vista más tarde

En el **Navegador** aparece la carpeta **Vistas explosionadas** (*Exploded Views*):

- **Doble clic** en una vista: el diseño se muestra explosionado.
- **Otro doble clic**: vuelve a mostrarse montado.
- La fila está **en negrita** mientras la vista se muestra.

Con la vista mostrada puedes seleccionar piezas, cambiarles el aspecto y usar **Medir** sobre las piezas separadas. El resto de herramientas trabajan con el diseño montado, y al terminar se vuelve a mostrar explosionado.

### Usarla en un plano

En un dibujo (plano en 2D), al crear una **Vista base** (*Base View*) puedes elegir una vista explosionada. El plano dibuja las piezas separadas con sus líneas de rastro, y admite globos y lista de materiales igual que una vista montada.

---

## 7. Animaciones

MitCad tiene **cuatro** formas de animar. De la más sencilla a la más completa:

| Forma | Para qué sirve | Dónde está |
|---|---|---|
| **Plataforma giratoria** | La cámara da vueltas alrededor del modelo | Vista › Plataforma giratoria (*View › Turntable*) |
| **Animar unión** | Una unión se mueve sola de un extremo a otro | Ensamblar › Animar unión |
| **Vista explosionada** | Las piezas se separan y se juntan | Panel Explosionar › Reproducir (apartado 6) |
| **Estudio de movimiento** | Varias uniones moviéndose con tiempos que tú decides | Ensamblar › Estudio de movimiento… |

### 7.1. Animar unión (lo más rápido)

**Animar unión** (*Animate Joint*) mueve una unión **adelante y atrás entre sus límites**, sin parar, hasta que tú la detengas. Sirve para comprobar que nada roza ni choca.

- Anima la unión que tengas seleccionada en la línea de tiempo; si no hay ninguna, la más nueva.
- Si la unión **no tiene límites**: un giro da una vuelta entera y vuelve; un deslizamiento se mueve 25 mm a cada lado.
- Mientras se anima puedes girar, desplazar y acercar la vista para mirarla desde todos los lados.
- No cambia nada en el diseño.

Para pararla: tecla `Esc`, pulsar **Animar unión** otra vez, usar otro comando, seleccionar otra cosa en la línea de tiempo o cambiar el diseño.

### 7.2. Estudio de movimiento (animación a medida)

Un **estudio de movimiento** funciona como un cuaderno de dibujos animados:

- La animación tiene **pasos** (las páginas del cuaderno).
- Tú dices cuánto vale una unión en algunos pasos. Cada uno de esos valores es una **clave**.
- Entre dos claves, MitCad rellena el movimiento de forma uniforme. Antes de la primera clave y después de la última, el valor se queda quieto.

**Cómo empezar:** **Ensamblar › Estudio de movimiento…**, o **Reproducir** sobre un estudio de la carpeta **Estudios de movimiento** del Navegador.

**Lo que hay en el panel del estudio:**

| Control | En inglés | Qué hace |
|---|---|---|
| **Deslizador de pasos** | Step slider | Va a un paso. `Alt` + `S` le da el teclado: las flechas mueven un paso; `RePág`/`AvPág`, diez; `Inicio`/`Fin`, al primero y al último. |
| **Lista de claves** | Keys | Una fila por cada movimiento de cada unión, con sus claves escritas como `paso: valor`. |
| **Agregar clave** | Add Key | Pone una clave en el paso actual para el movimiento seleccionado. Usa el valor que hayas escrito; si no, la posición que tiene la unión en el diseño. |
| **Quitar clave** | Remove Key | Borra una clave. |
| **Reproducir / Pausa** | Play / Pause | Pone en marcha o detiene la animación. |
| **Bucle** | Loop | Repite la animación sin parar. |
| **Velocidad** | Speed | Más rápido o más lento. |
| **Conservar posición** | Keep Position | Deja el diseño tal como se ve en el paso mostrado. |

**Ejemplo: abrir una bisagra de 0° a 90°**

1. Abre **Estudio de movimiento…**.
2. Selecciona la fila del movimiento de la bisagra.
3. Con el deslizador en el **primer paso**, escribe `0` y pulsa **Agregar clave**.
4. Lleva el deslizador al **último paso**, escribe `90` y pulsa **Agregar clave**.
5. Pulsa **Reproducir**.

Cosas que conviene saber:

- Una unión **cilíndrica** tiene dos movimientos (deslizar y girar), así que tiene **dos filas**.
- Si pones una clave en un paso que ya tenía una, se cambia su valor.
- La reproducción **no cambia el diseño** hasta que pulses **Conservar posición**.
- Los estudios se guardan dentro del diseño.

### 7.3. Que las piezas choquen: conjuntos de contacto

Sin ayuda, las piezas en una animación se atraviesan como fantasmas. Un **Conjunto de contacto** (*Contact Set*) le dice a MitCad qué piezas no pueden atravesarse.

1. **Ensamblar › Conjunto de contacto**.
2. Elige dos o más componentes.

A partir de ahí, estos movimientos se paran cuando dos piezas del conjunto se tocan (a menos de 0,01 mm): arrastrar una pieza, **Accionar unión**, **Animar unión** (que da la vuelta ahí) y la reproducción de un estudio de movimiento.

---

## 8. Guardar la animación como vídeo

Todas las animaciones se guardan desde el mismo sitio: **Archivo › Exportar plataforma giratoria…** (*File › Export Turntable…*). También aparece dentro de **Archivo › Exportar…** como el tipo *Animación giratoria de la vista*.

### Paso 1. Elegir qué se anima

La opción **Animar** (*Animate*) decide qué se mueve en el vídeo:

| Opción | En inglés | Qué graba |
|---|---|---|
| **Giro de la cámara** | Camera Turn | La cámara dando vueltas alrededor del modelo. |
| **Vista explosionada** | Exploded View | Las piezas separándose. |
| **Estudio de movimiento** | Motion Study | El mecanismo moviéndose. |

Con las dos últimas eliges **cuál** (si tienes varias) y el tramo **Desde … a …**:

- Una **vista explosionada** va por defecto de montado (0 s) a explosionado. Su duración sale de sumar el **Tiempo** de sus pasos: 3 segundos a 24 fotogramas por segundo son 72 fotogramas.
- Un **estudio de movimiento** va de su primer paso al último, con un fotograma por paso (lo puedes cambiar).

### Paso 2. Ajustar el vídeo

| Opción | En inglés | Qué eliges |
|---|---|---|
| **Guardar como** | Save as | Vídeo MP4, vídeo WebM, cualquiera de los dos con sus fotogramas PNG, o solo fotogramas PNG. |
| **Archivo** | File | Dónde se guarda. |
| **Eje** y **Ángulo** | Axis, Angle | Sobre qué eje gira la cámara y cuánto (360° por defecto; negativo gira al revés). |
| **Fotogramas, Velocidad de fotogramas, Duración** | Frames, Frame rate, Duration | Cuántas imágenes y cuántas por segundo. |
| **Tamaño** | Size | El de la vista, 1280 × 720, 1920 × 1080, 3840 × 2160 o uno a medida. |
| **Estilo** | Style | Como se ve en pantalla, o **Renderizado** (imagen realista, mucho más lento). |
| **Girar también la cámara** | Turn the camera too | La cámara gira mientras las piezas se mueven. |
| **Encuadre** | Framing | **La cámara de la vista** (fija) o **Seguir las piezas** (*Follow the parts*). |

**Seguir las piezas** es muy útil para explosionados: la cámara se aleja poco a poco para que las piezas que se separan no se salgan de la imagen.

### Paso 3. Tener FFmpeg instalado (solo para vídeo)

MitCad hace el vídeo con **FFmpeg**, un programa gratuito que **no viene incluido**. Tienes que instalarlo aparte (en Windows, desde la web de FFmpeg; en Linux, desde el gestor de paquetes; en Mac, con Homebrew), o indicarle a MitCad dónde está con **Buscar FFmpeg…** (*Locate FFmpeg…*) en el propio cuadro.

**Sin FFmpeg sí puedes guardar los fotogramas PNG.** Se guardan en una carpeta como `frame-0001.png`, `frame-0002.png`…, y luego puedes montar el vídeo o un GIF con otro programa.

> MitCad **no exporta GIF** directamente, según la guía: solo MP4, WebM o imágenes PNG.

Después de exportar, el diseño vuelve a mostrarse como estaba; no cambia nada.

---

## 9. Diferencias con SolidCraft

Si vienes del [manual de SolidCraft](../manual-solidcraft/README.md), esto es lo que cambia:

| | SolidCraft | MitCad |
|---|---|---|
| ¿Funciona en el navegador? | Sí | No, solo escritorio |
| Explosionado | Un deslizador automático | Automático **y** pasos a mano, con giros y líneas de rastro |
| Ver una vista explosionada guardada | No encontré cómo | Doble clic en el Navegador |
| Animar la explosión | Solo con órdenes para scripts | Botón **Reproducir** en el panel |
| Formato de salida | GIF | MP4, WebM o PNG (necesita FFmpeg para vídeo) |
| Animación rápida de una unión | Accionar uniones (a mano) | **Animar unión** (se mueve sola) |

La parte de SolidCraft está probada por mí; la de MitCad sale de su guía oficial.

---

## 10. Problemas frecuentes

| Me pasa esto | Por qué | Solución |
|---|---|---|
| No encuentro un botón | Los nombres pueden variar según la traducción | Pulsa `S` y escribe el nombre en español o en inglés. |
| **Explosión automática** no separa lo suficiente | El **Factor** es bajo | Sube el **Factor**. |
| Una pieza sale en una dirección rara | La explosión automática usa X, Y o Z | Edita ese paso (doble clic) y elige otra **Dirección**, o señala un borde con **Geometría designada**. |
| No puedo guardar el vídeo | Falta FFmpeg | Instálalo, o usa **Buscar FFmpeg…**, o guarda **fotogramas PNG**. |
| En el vídeo las piezas se salen de la imagen | La cámara está fija | En **Encuadre**, elige **Seguir las piezas**. |
| Las piezas se atraviesan al animar | No hay conjunto de contacto | Crea un **Conjunto de contacto** con esas piezas. |
| **Animar unión** apenas mueve una pieza deslizante | Sin límites, solo se mueve 25 mm a cada lado | Ponle límites a la unión, o usa un **Estudio de movimiento**. |
| Reproduzco el estudio pero el diseño no se queda así | La reproducción no cambia el diseño | Pulsa **Conservar posición**. |
| Una vista explosionada ya no mueve una pieza | Borraste la pieza o la sacaste de ese componente | MitCad avisa; edita la vista y añade el paso de nuevo. |

---

## 11. Lo que no está comprobado

- **Nada de este manual está probado en el programa.** No pude instalar MitCad donde trabajo: su instalador está en una página de descargas a la que no tenía acceso, y compilarlo desde el código fuente exige horas y muchas dependencias.
- **No hay pantallazos.** El repositorio oficial tampoco trae capturas de estas funciones que pudiera reutilizar.
- **Los nombres en español** vienen del archivo de traducción del programa, no de verlos en pantalla. Alguno puede aparecer distinto.
- **La posición exacta de los botones** dentro de cada panel no la conozco.
- MitCad cambia muy deprisa (publica versiones a menudo). Este manual corresponde a la **0.89.0**.

Si instalas MitCad y me pasas capturas de tu pantalla, puedo añadirlas al manual y corregir lo que no coincida.

### Fuentes

- Web oficial: <https://mitcad.org/>
- Repositorio: <https://github.com/mitcad/Mitcad>
- Guía de usuario oficial: <https://github.com/mitcad/Mitcad/blob/main/docs/user-guide.md> (secciones *Quick start*, *The window*, *View and navigation*, *Components and assemblies*, *Joints and constraints*, *Motion studies and contact sets*, *Exploded views* y *Turntable animation*)
- Traducción al español del programa: `app/translations/mitcad_es.ts` del mismo repositorio
- Descargas: <https://github.com/mitcad/Mitcad/releases>
