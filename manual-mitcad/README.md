# Manual de MitCad: vistas explosionadas y animaciones

Este manual explica cómo usar **MitCad** para:

1. Unir piezas para que se muevan.
2. Hacer una **vista explosionada** (las piezas separadas, como en las instrucciones de un mueble).
3. Hacer **animaciones** y guardarlas como vídeo.

> **Cómo está hecho este manual**
>
> - Todas las capturas son **reales**: las hice el 14 de diciembre de 2026 con **MitCad 0.89.0** para Linux, con el programa puesto en español.
> - Uso siempre el mismo **modelo de prueba**, que está en la carpeta [`modelos/`](modelos/). Puedes abrirlo y repetir cada paso.
> - Los vídeos de ejemplo que salen del programa están en la carpeta [`salida/`](salida/).
> - Lo que **no** pude probar está dicho en el [apartado 11](#11-qué-está-probado-y-qué-no).
> - Este manual también está en PDF: [manual-mitcad.pdf](manual-mitcad.pdf). En el PDF las animaciones se ven como tiras de imágenes quietas.

---

## Índice

- [1. ¿Qué es MitCad?](#1-qué-es-mitcad)
- [2. Instalarlo y ponerlo en español](#2-instalarlo-y-ponerlo-en-español)
- [3. La ventana y cómo moverse](#3-la-ventana-y-cómo-moverse)
- [4. El modelo de prueba](#4-el-modelo-de-prueba)
- [5. Ensamblar: componentes y uniones](#5-ensamblar-componentes-y-uniones)
- [6. Vista explosionada](#6-vista-explosionada)
- [7. Animaciones](#7-animaciones)
- [8. Guardar la animación como vídeo](#8-guardar-la-animación-como-vídeo)
- [9. Diferencias con SolidCraft](#9-diferencias-con-solidcraft)
- [10. Problemas frecuentes](#10-problemas-frecuentes)
- [11. Qué está probado y qué no](#11-qué-está-probado-y-qué-no)

---

## 1. ¿Qué es MitCad?

MitCad es un programa gratuito y de código abierto para **dibujar piezas en 3D**. Funciona en Windows, Linux y macOS (en Mac necesita un procesador Apple Silicon y macOS 14.4 o más nuevo). No pide cuenta de usuario. Es un programa de escritorio: **no** funciona dentro del navegador.

Funciona igual que otros programas de este tipo:

- Dibujas una forma plana (**boceto**).
- La estiras para darle grosor (**extrusión**) y ya tienes una pieza.
- Juntas varias piezas con **uniones** (bisagras, carriles…). Eso es un **ensamblaje**.
- Con el ensamblaje puedes separarlo para enseñar cómo se monta (**vista explosionada**) o hacer que se mueva (**animación**).

---

## 2. Instalarlo y ponerlo en español

### Descargar

La web es <https://mitcad.org/> y las descargas están en la página de versiones de GitHub: <https://github.com/mitcad/Mitcad/releases>

| Tu ordenador | Archivo que descargas |
|---|---|
| Windows | `mitcad-<versión>-windows-x64.exe` (instalador) o el `.zip` portátil |
| Linux | `Mitcad-<versión>-x86_64.AppImage` |
| Mac | `Mitcad-<versión>-macos-arm64.dmg` |

Yo usé el de Linux (`Mitcad-0.89.0-x86_64.AppImage`).

### Idioma

MitCad trae traducción al español. Según la guía oficial, el idioma se elige en **Preferencias › General › Idioma**, y la opción **Automático** usa el idioma de tu sistema. (Yo lo puse en español al arrancar el programa, no desde ese menú.)

---

## 3. La ventana y cómo moverse

Así se ve MitCad con el modelo de prueba abierto:

![Ventana de MitCad con el modelo de prueba](img/m01-ventana.png)

| Zona | Dónde está | Para qué sirve |
|---|---|---|
| **Pestañas y botones** | Arriba | Las pestañas **Sólido, Superficie, Láminas, Ensamblaje, Construir, Gestionar**. Cada una enseña sus botones debajo. |
| **Buscar comandos** | Arriba a la derecha | Escribes el nombre de una herramienta y la abre. |
| **Navegador** | Izquierda | La lista de todo lo que hay: piezas (`Base:1`, `Carro:1`…), la carpeta **Uniones**, las **Vistas explosionadas** y los **Estudios de movimiento**. |
| **Cubo de orientación** | Arriba a la derecha de la zona 3D | Dice hacia dónde miras (SUPERIOR, FRONTAL, DERECHA). |
| **Línea de tiempo** | Abajo | Un icono por cada paso que has dado. Aquí hay 4 piezas y 3 uniones. |
| **Panel del comando** | Derecha (solo cuando usas una herramienta) | Las opciones de esa herramienta, con **Aceptar** y **Cancelar**. |

Justo encima de la línea de tiempo sale una franja con mensajes: te dice qué espera el programa que hagas («seleccione componentes», «Hecho», «Comando cancelado»…).

### Moverse con el ratón

| Quiero… | Hago… | ¿Probado? |
|---|---|---|
| **Desplazar** la vista | Arrastrar con el **botón central** (la rueda pulsada) | Sí |
| **Acercar / alejar** | Girar la **rueda** | Sí |
| **Girar** la vista (orbitar) | `Mayús` + arrastrar con el **botón central** | No, viene de la guía oficial |

En la barrita flotante de abajo, el segundo botón **encuadra** todo el modelo en la pantalla.

### El buscador de comandos

Haz clic en **Buscar comandos** (o pulsa la tecla `S`, según la guía) y escribe parte del nombre. Sale una lista, y al lado de cada herramienta pone **dónde está** en los menús. Lo vas a necesitar en el apartado 8, porque hay una herramienta que no tiene botón.

---

## 4. El modelo de prueba

Para probar todo usé un montaje muy sencillo, con cuatro piezas:

| Pieza | Forma | Cómo está unida a la base |
|---|---|---|
| **Base** | Placa de 100 × 60 × 10 mm | Está **fija** (no se mueve). |
| **Carro** | Bloque de 20 × 20 × 15 mm | Unión **Deslizante** (`Joint1`): se desliza a lo largo de X, entre −20 y +20 mm. |
| **Brazo** | Barra de 50 × 10 × 6 mm | Unión **De revolución** (`Joint2`): gira como una aguja de reloj, entre −90° y +90°. |
| **Eje** | Cilindro de 8 mm de diámetro y 25 mm de alto | Unión **Rígida** (`Joint3`): está pegado. |

Archivos:

- [`modelos/modelo-prueba.mitcad`](modelos/modelo-prueba.mitcad): el diseño, ya con la vista explosionada `Explode1` y el estudio de movimiento `Study1` que se hacen en este manual. Ábrelo con **Archivo › Abrir…**.
- [`modelos/construir-modelo.json`](modelos/construir-modelo.json): la receta con la que lo construí.

> **Aviso sincero:** las piezas y las tres uniones de este modelo **no** las hice con el ratón. Las creé con la herramienta de línea de órdenes que trae MitCad (`mitcad-cli run construir-modelo.json --save modelo.mitcad`), porque era más rápido y exacto. Todo lo demás (explosión, animaciones, vídeos) sí lo hice con el ratón en la ventana del programa.

Si prefieres dibujar una pieza a mano, la guía oficial da este «inicio rápido» (yo no lo probé): **Crear boceto** (`Alt` + `S`) sobre el plano XY → `R` para un rectángulo → `Ctrl` + `Intro` para terminar el boceto → `E` para extruir.

---

## 5. Ensamblar: componentes y uniones

Para animar o explosionar necesitas **varias piezas** (en MitCad se llaman **componentes**) y, para animar, **uniones** entre ellas.

### Dónde están las herramientas

Haz clic en la pestaña **Ensamblaje**. Aparecen estos botones:

![Pestaña Ensamblaje](img/m02-ensamblaje.png)

De izquierda a derecha: **Componente, Unión, En posición, Origen, Rígido, Restricción, Accionar, Animar** y **Explosionar**.

Debajo de los botones pone **Ensamblar ▾**. Si haces clic ahí, se abre la lista completa:

![Menú Ensamblar desplegado](img/m03-menu-ensamblar.png)

| En el menú | Qué hace |
|---|---|
| **Nuevo componente** | Crea una pieza nueva dentro del diseño. |
| **Unión** (tecla `J`) | Conecta dos piezas y dice cómo pueden moverse. |
| **Unión en posición actual** | Une dos piezas tal como están colocadas, sin moverlas. |
| **Grupo rígido** | Pega varias piezas para que se muevan como una sola. |
| **Accionar unión** | Mueve una unión al valor que tú escribas. |
| **Conjunto de contacto** | Hace que las piezas choquen en vez de atravesarse. |
| **Animar unión** | La unión se mueve sola, de un lado a otro. |
| **Estudio de movimiento…** | Una animación con varios movimientos. **Solo está en este menú**, no tiene botón grande. |
| **Explosionar…** | Crea una vista explosionada. |

(En la pestaña **Sólido** también hay un grupo **Ensamblar** más pequeño, con **Componente, Unión** y **Restricción**. Se ve en la primera captura.)

### El panel de una unión

Al pulsar **Unión** se abre este panel a la derecha:

![Panel Unión con la lista de tipos](img/m04-union-tipos.png)

- **Origen A** y **Origen B** son los dos puntos que se van a juntar: uno en cada pieza. El botón azul («Seleccionando…») es el que está esperando tu clic.
- **Tipo** dice cómo se podrá mover. En la captura está la lista abierta.
- **Desfase X, Desfase Y, Desfase** y **Ángulo** separan o giran un poco una pieza respecto a la otra.
- **Invertir** le da la vuelta a la pieza.
- Abajo, el programa te va diciendo qué falta («Seleccione origen a.»).

| Tipo | Cómo se mueve | Ejemplo |
|---|---|---|
| **Rígida** | No se mueve | Dos piezas pegadas (el Eje del modelo) |
| **De revolución** | Gira sobre un eje | Una bisagra (el Brazo) |
| **Deslizante** | Se desliza en línea recta | Un cajón (el Carro) |
| **Cilíndrica** | Gira y se desliza | Un pasador |
| **Pasador-ranura** | Gira y se mueve por una ranura | Un pestillo |
| **Plana** | Se desliza sobre una superficie | Un vaso sobre la mesa |
| **Bola** | Gira en todas direcciones | Una rótula |

Según la guía oficial, los pasos son: pulsar **Unión**, hacer clic en un punto de la primera pieza (origen A), hacer clic en un punto de la segunda (origen B), elegir el **Tipo** y **Aceptar**. Yo abrí el panel y vi sus opciones, pero no llegué a crear una unión con clics (las del modelo vienen de la receta).

### Probar una unión: Accionar unión

**Accionar unión** mueve una unión a un valor exacto. Es como girar la manecilla de un reloj con el dedo.

1. Pulsa **Accionar** (o **Ensamblar ▾ › Accionar unión**).
2. Se abre el panel. En mi prueba ya venía elegida la unión del Brazo; sobre ella se dibuja un **anillo naranja**.

   ![Accionar unión, con el brazo a 0 grados](img/m05-accionar-0.png)

3. En **Ángulo** escribe `60` y pulsa `Tab`. El brazo gira 60° al momento:

   ![Accionar unión, con el brazo a 60 grados](img/m06-accionar-60.png)

4. **Aceptar** deja la pieza ahí. **Cancelar** la devuelve a donde estaba (es lo que hice yo).

En **Movimiento** pone qué se mueve: `Giro Z` para una bisagra. Para elegir otra unión, haz clic en ella; la `×` de la fila **Unión** borra la elección.

---

## 6. Vista explosionada

Una **vista explosionada** enseña el montaje desarmado. Separa las piezas **por pasos** y dibuja unas rayitas finas que indican de dónde ha salido cada pieza.

**No cambia el diseño**: las piezas siguen unidas igual. La vista se guarda dentro del archivo.

### Paso 1. Abrir el cuadro

Pulsa **Explosionar** en la pestaña Ensamblaje. Se abre un cuadro flotante llamado **Explosionar**, vacío:

![Cuadro Explosionar vacío](img/m09-explosionar-vacio.png)

Abajo te lo dice él mismo: «Aún no hay vista explosionada: Explosión automática crea una, o Nueva vista explosionada».

> **Truco:** el cuadro sale en medio y tapa el modelo. Arrástralo por su barra de título a una esquina. También se puede hacer más pequeño; yo lo encogí para las capturas.

### Paso 2. Explosión automática

Pulsa **Explosión automática**. MitCad crea la vista `Explode1` con **un paso por cada pieza** y la enseña ya separada:

![Resultado de la explosión automática](img/m10-explosion-auto.png)

Fíjate en tres cosas:

- **La tabla** tiene una fila por paso. La columna **Mover** dice cuánto y hacia dónde se mueve cada pieza (por ejemplo, `25.671 mm X`), y **Tiempo** cuánto dura ese paso en la animación (1 segundo cada uno).
- **En el Navegador** (izquierda) ha aparecido la carpeta **Vistas explosionadas** con `Explode1` en negrita.
- **En la vista 3D**, las líneas de rayas son las «líneas de trayectoria»: unen cada pieza con su sitio.

**El Factor.** La casilla **Factor** decide cuánto se separan las piezas. Con `1.00` a mí se me iban muy lejos (la base bajaba 117 mm). Escribí `0.5`, pulsé otra vez **Explosión automática** y todas las distancias quedaron a la mitad (la base baja 58,5 mm). Esa es la captura de arriba.

¿Cómo decide MitCad hacia dónde va cada pieza? Según la guía oficial, cada pieza se aleja del centro en la dirección principal (X, Y o Z) en la que está, una distancia proporcional a su tamaño; y si tiene una unión deslizante o cilíndrica, sale a lo largo de ese deslizamiento. En mi prueba también movió la **Base**, aunque está fija.

### Paso 3. Ver la explosión en movimiento

Los botones de abajo del cuadro son como los de un reproductor de vídeo:

| Botón | Qué hace |
|---|---|
| **Reproducir** | Pasa de montado a explosionado, paso a paso. |
| **Reproducir hacia atrás** | Lo vuelve a montar. |
| **Paso anterior / Paso siguiente** | Avanza o retrocede un solo paso. |
| **La barra azul** | Arrástrala para ir a cualquier momento. A su derecha pone el tiempo (`4.00 / 4.00 s`). |

Después de **Reproducir hacia atrás**, el modelo queda montado y el contador marca `0.00 / 4.00 s`:

![Modelo montado tras reproducir hacia atrás](img/m12-explosion-montado.png)

Y esto es lo que se ve al pulsar **Reproducir** ([versión animada](img/m11-explosion-reproducir.gif)):

![Cuatro momentos de la explosión](img/tira-explosion-ui.png)

### Paso 4. Añadir un paso a mano

Quise que, al final, el **Eje** subiera 20 mm más. Así se hace:

1. Pulsa **Agregar paso**. A la derecha se abre el panel **Paso de explosión**.
2. Haz clic en la pieza (yo, en el Eje). En **Componentes** pasa a poner «Selección: 1» y sobre la pieza aparecen una **flecha** y un **anillo** naranjas.
3. Elige la **Dirección** (`Z` es hacia arriba) y escribe la **Distancia**: `20`.

   ![Panel Paso de explosión](img/m13-paso-manual.png)

4. Pulsa **Aceptar**.

| Opción del panel | Qué es |
|---|---|
| **Componentes** | Las piezas que mueve este paso. |
| **Dirección** y **Distancia** | Hacia dónde y cuántos milímetros se mueven. |
| **Eje** y **Ángulo** | Alrededor de qué giran y cuántos grados. |
| **Líneas de rastro** | Dibuja la rayita que une la pieza con su sitio. |
| **Tiempo** | Cuántos segundos dura este paso. |

Si no escribes ni distancia ni ángulo, el panel avisa en rojo: «Falló: Indique una distancia o un ángulo», y no deja aceptar.

El paso nuevo aparece al final de la tabla como `Step 5`, y la animación pasa a durar 5 segundos:

![El paso nuevo en la tabla](img/m14-paso-anadido.png)

Con **Editar paso**, **Quitar paso**, **Subir** y **Bajar** puedes corregir, borrar y reordenar los pasos (estos cuatro botones no los probé).

### Paso 5. Cerrar, y volver a verla cuando quieras

Pulsa **Cerrar**. La vista se queda guardada en el **Navegador**, dentro de **Vistas explosionadas**:

![La vista explosionada en el Navegador](img/m15-navegador-explosion.png)

- **Doble clic** sobre `Explode1`: el modelo cambia entre **explosionado** y **montado**. Lo probé: con un doble clic volvió a verse montado.
- Para cambiar pasos, vuelve a pulsar **Explosionar**.

Según la guía oficial, una vista explosionada también se puede poner en un **plano** en 2D (al crear una *Vista base*). No lo probé.

---

## 7. Animaciones

MitCad tiene **cuatro** formas de animar:

| Forma | Para qué sirve | Dónde está |
|---|---|---|
| **Animar unión** | Una unión se mueve sola de un extremo al otro | Botón **Animar** |
| **Vista explosionada** | Las piezas se separan y se juntan | Cuadro Explosionar › **Reproducir** (apartado 6) |
| **Estudio de movimiento** | Varias uniones moviéndose a la vez, como tú decidas | **Ensamblar ▾ › Estudio de movimiento…** |
| **Giro de la cámara** | La cámara da vueltas alrededor del modelo | Al exportar el vídeo (apartado 8) |

### 7.1. Animar unión (lo más rápido)

Pulsa el botón **Animar**. No pregunta nada: la unión empieza a moverse **adelante y atrás entre sus límites**, sin parar. El botón se queda hundido mientras dura.

![Animar unión en marcha](img/m07-animar-union.png)

En mi prueba se puso a girar el **Brazo** entre −90° y +90° ([versión animada](img/m08-animar-union.gif)):

![Cuatro momentos de Animar unión](img/tira-animar-union.png)

- **¿Qué unión anima?** Según la guía, la que tengas seleccionada en la línea de tiempo y, si no hay ninguna, la más nueva. A mí, sin seleccionar nada, me animó la bisagra del Brazo.
- **Para pararla:** tecla `Esc` (es lo que usé). Según la guía también vale pulsar **Animar** otra vez o usar otra herramienta.
- No cambia nada en el diseño: al parar, el brazo vuelve a su sitio.
- Según la guía, si la unión no tiene límites, un giro da una vuelta entera y un deslizamiento se mueve 25 mm a cada lado.

### 7.2. Estudio de movimiento (animación a medida)

Un **estudio de movimiento** funciona como un cuaderno de dibujos animados:

- La animación tiene **pasos** (las páginas del cuaderno). Por defecto, 100.
- Tú dices cuánto vale una unión en algunos pasos. Cada uno de esos valores es una **clave**.
- Entre dos claves, MitCad rellena el movimiento él solo.

Voy a hacer que el **Carro** se deslice de −15 a +20 mm mientras el **Brazo** gira de 0° a 90°.

**1. Abrir el cuadro.** **Ensamblar ▾ › Estudio de movimiento…**. Se abre el cuadro y se crea `Study1`, que también aparece en el Navegador, en la carpeta **Estudios de movimiento**:

![Cuadro Estudio de movimiento vacío](img/m16-estudio-vacio.png)

| Parte del cuadro | Qué es |
|---|---|
| **Estudio** | Cuál estás editando. |
| **Pasos** | Cuántos pasos tiene (100). |
| **Paso** | La barra para ir a un paso. A su derecha pone `0 / 100`. |
| **Reproducir**, **Bucle**, **Velocidad** | Ponerlo en marcha, repetirlo sin fin, y más rápido o más lento. |
| **La tabla** | Una fila por cada movimiento con claves. |
| **El desplegable de abajo** (`Joint1 tx`) | Para elegir qué movimiento vas a tocar. |
| **Valor**, **Agregar clave**, **Quitar clave** | Para poner o borrar una clave en el paso actual. |
| **Conservar posición** | Deja el diseño tal como se ve ahora. |

Los movimientos tienen nombres cortos: `Joint1 tx` es «la unión 1, deslizarse en X» y `Joint2 rz` es «la unión 2, girar en Z».

**2. Primera clave del Carro.** Con la barra **Paso** en `0` y `Joint1 tx` en el desplegable, escribe `-15` en **Valor** y pulsa **Agregar clave**. En la tabla sale la fila `Joint1 · tx · 0: -15 mm`.

**3. Segunda clave del Carro.** Lleva la barra **Paso** hasta el final (`100 / 100`); yo hice clic en ella y pulsé la tecla `Fin`. Escribe `20` en **Valor**:

![Escribiendo la segunda clave](img/m17-estudio-clave.png)

Pulsa **Agregar clave**. La fila pasa a decir `0: -15 mm, 100: 20 mm`, y abajo sale el mensaje «Clave agregada en el paso 100: este movimiento tiene 2 claves».

**4. Claves del Brazo.** En el desplegable elige `Joint2 rz`. Con el paso en `100`, escribe `90` y **Agregar clave**. Vuelve al paso `0` (clic en la barra y tecla `Inicio`), escribe `0` y **Agregar clave**. Los giros se escriben en **grados**. Queda así:

![El estudio con sus cuatro claves](img/m18-estudio-claves.png)

**5. Reproducir.** Pulsa **Reproducir**. El botón cambia a **Pausa**, la barra avanza sola y la columna **En el paso** va diciendo el valor de cada unión en ese instante (en la captura, paso 71: carro en 9,85 mm y brazo en 63,9°):

![El estudio reproduciéndose](img/m19-estudio-reproduciendo.png)

**6. Cerrar.** Pulsa **Cerrar**. El estudio queda guardado en el diseño.

Cosas que conviene saber:

- Reproducir **no cambia el diseño**. Si quieres que las piezas se queden como en el paso que ves, pulsa **Conservar posición** (no lo probé).
- Si pones una clave en un paso que ya tenía una, cambia su valor (según la guía).
- La posición del renglón **Valor** baja o sube un poco cuando aparece el mensaje de abajo. No es un fallo.

### 7.3. Que las piezas choquen: conjuntos de contacto

Sin ayuda, las piezas se atraviesan como fantasmas al animarse. Un **Conjunto de contacto** (**Ensamblar ▾ › Conjunto de contacto**) le dice a MitCad qué piezas no pueden atravesarse: eliges dos o más componentes y, desde entonces, el movimiento se para cuando se tocan.

Esto viene de la guía oficial; yo vi la herramienta en el menú pero **no la probé**.

---

## 8. Guardar la animación como vídeo

Todas las animaciones se guardan con la misma herramienta: **Exportar plataforma giratoria…**

### Paso 1. Encontrar la herramienta

**No tiene botón.** Hay que buscarla:

1. Haz clic en **Buscar comandos** (arriba a la derecha).
2. Escribe `plataforma`.
3. Elige **Exportar plataforma giratoria…** (al lado pone «Sin lugar en la barra de herramientas»).

![Buscando la herramienta de exportar](img/m20-buscar-exportar.png)

La otra, **Plataforma giratoria** a secas, solo hace girar el modelo en pantalla; no guarda nada.

### Paso 2. El cuadro de exportar

Se abre el cuadro **Exportar animación giratoria**:

![Cuadro Exportar animación giratoria](img/m21-exportar-dialogo.png)

| Opción | Qué eliges |
|---|---|
| **Guardar como** | El formato (ver más abajo). |
| **Archivo** | Dónde se guarda. **Examinar…** abre la ventana para elegir carpeta. |
| **Codificador de vídeo** | Dice si ha encontrado FFmpeg (ver paso 5). |
| **Animar** | Qué se mueve en el vídeo (ver paso 3). |
| **Eje** y **Ángulo** | Sobre qué eje gira la cámara y cuánto (360° es una vuelta entera). |
| **Fotogramas**, **Velocidad de fotogramas**, **Duración** | Cuántas imágenes, cuántas por segundo y cuánto dura. Por defecto: 72 imágenes a 24 por segundo = 3 segundos. |
| **Tamaño** | El de la vista, o uno a medida con **Ancho y alto**. |
| **Estilo** | Cómo se pintan las piezas. Por defecto, igual que en pantalla. |

### Paso 3. Elegir qué se anima

El desplegable **Animar** tiene tres opciones:

![Las tres opciones de Animar](img/m23-exportar-animar.png)

| Opción | Qué graba |
|---|---|
| **Giro de la cámara** | La cámara dando una vuelta alrededor del modelo quieto. |
| **Vista explosionada** | Las piezas separándose. |
| **Estudio de movimiento** | El mecanismo moviéndose. |

Al elegir **Vista explosionada**, el cuadro cambia:

![Exportar una vista explosionada](img/m24-exportar-explosion.png)

- **Vista explosionada**: cuál (`Explode1`).
- **Desde … a …**: qué trozo, en segundos (de `0.00 s` a `5.00 s`, que es lo que suman los pasos).
- **Girar también la cámara**: si lo marcas, la cámara da vueltas mientras las piezas se separan.
- **Encuadre**: **La cámara de la vista** (fija) o **Seguir las piezas**. Con la segunda, la cámara se aleja para que las piezas no se salgan de la imagen. Es la que usé.
- Los **Fotogramas** se calculan solos: 5 segundos × 24 = 120.

Al elegir **Estudio de movimiento**:

![Exportar un estudio de movimiento](img/m25-exportar-estudio.png)

- **Estudio de movimiento**: cuál (`Study1`).
- **Desde … a …**: de qué paso a qué paso (de `0` a `100`).
- Sale un fotograma por paso: 101 imágenes, que a 24 por segundo son 4,21 segundos.

### Paso 4. Elegir el formato de salida

El desplegable **Guardar como** tiene cinco opciones:

![Formatos de salida](img/m26-exportar-formatos.png)

| Formato | Qué obtienes |
|---|---|
| **Vídeo MP4** | Un vídeo `.mp4`. Es el que se abre en casi cualquier sitio. |
| **Vídeo MP4 y fotogramas PNG** | El vídeo y, además, cada imagen suelta. |
| **Vídeo WebM** | Un vídeo `.webm`, pensado para páginas web. |
| **Vídeo WebM y fotogramas PNG** | Lo mismo, con las imágenes sueltas. |
| **Fotogramas PNG** | Solo las imágenes, una por fotograma. |

MitCad **no guarda GIF**. Si quieres un GIF, hay que hacerlo después a partir del vídeo.

### Paso 5. FFmpeg

Para hacer vídeo, MitCad usa **FFmpeg**, un programa gratuito que **no viene incluido**. En mi ordenador ya estaba instalado y el cuadro lo encontró solo: en **Codificador de vídeo** pone `FFmpeg, /usr/bin/ffmpeg`. Si no lo encuentra, instálalo y pulsa **Buscar FFmpeg…** para decirle dónde está. Según la guía, sin FFmpeg sí puedes guardar **Fotogramas PNG**.

### Paso 6. Exportar

Pulsa **Exportar**. Sale una ventanita con el avance («Codificando el vídeo… 98%») y un botón **Cancelar**:

![Ventana de progreso al exportar](img/m22-exportando.png)

Cada vídeo tardó menos de medio minuto. Al terminar, el modelo se queda como estaba.

### Lo que salió

Exporté los tres tipos en **Vídeo MP4**. MitCad los guardó a 1440 × 900 píxeles (el tamaño de mi vista), con códec H.264 y 24 imágenes por segundo:

| Vídeo | Qué elegí en Animar | Imágenes | Duración |
|---|---|---|---|
| [`salida/giro-camara.mp4`](salida/giro-camara.mp4) | Giro de la cámara | 72 | 3,0 s |
| [`salida/explosion.mp4`](salida/explosion.mp4) | Vista explosionada, encuadre *Seguir las piezas* | 120 | 5,0 s |
| [`salida/estudio.mp4`](salida/estudio.mp4) | Estudio de movimiento | 101 | 4,2 s |

**Giro de la cámara** ([GIF](salida/giro-camara.gif)):

![Cuatro fotogramas del giro de cámara](img/tira-giro-camara.png)

**Vista explosionada** ([GIF](salida/explosion.gif)). Se ve cómo la cámara se aleja para que quepan las piezas:

![Cuatro fotogramas del vídeo de explosión](img/tira-explosion.png)

**Estudio de movimiento** ([GIF](salida/estudio.gif)). El carro avanza y el brazo gira a la vez:

![Cuatro fotogramas del vídeo del estudio](img/tira-estudio.png)

> Los `.mp4` de la carpeta `salida/` los **reduje** a 960 píxeles de ancho para que ocupen poco; los que hace MitCad pesaban entre 3 y 9 MB. Los `.gif` y las tiras de imágenes los hice yo después con FFmpeg a partir de esos vídeos; no salen de MitCad.

---

## 9. Diferencias con SolidCraft

Si vienes del [manual de SolidCraft](../manual-solidcraft/README.md), esto es lo que cambia:

| | SolidCraft | MitCad |
|---|---|---|
| ¿Funciona en el navegador? | Sí | No, solo escritorio |
| Explosionado | Un deslizador automático | Automático **y** pasos a mano, con giros y líneas |
| Ver una vista explosionada guardada | No encontré cómo | Doble clic en el Navegador |
| Animar la explosión | Solo con órdenes para scripts | Botón **Reproducir** en el cuadro |
| Animación rápida de una unión | Accionar uniones (a mano) | **Animar** (se mueve sola) |
| Formato de salida | GIF | MP4, WebM o imágenes PNG (hace falta FFmpeg para vídeo) |

Las dos columnas salen de mis pruebas con cada programa.

---

## 10. Problemas frecuentes

| Me pasa esto | Por qué | Solución |
|---|---|---|
| No encuentro **Exportar plataforma giratoria…** | No tiene botón, y en el menú **Archivo** no la vi como entrada propia | **Buscar comandos** y escribir `plataforma`. |
| No encuentro **Estudio de movimiento…** | No tiene botón grande | Está en la lista **Ensamblar ▾**. |
| El cuadro **Explosionar** me tapa el modelo | Sale en el centro | Arrástralo a una esquina por su barra de título. |
| La explosión automática separa demasiado (o poco) | El **Factor** | Cambia el **Factor** y pulsa otra vez **Explosión automática**. |
| No me deja aceptar un paso de explosión | Falta la distancia o el ángulo | Escribe uno de los dos. |
| Pulso **Agregar clave** y no pasa nada | El renglón se ha movido y has hecho clic en otro sitio | Mira que el clic caiga en el botón; el renglón baja cuando sale un mensaje. |
| En el vídeo las piezas se salen de la imagen | La cámara está fija | En **Encuadre**, elige **Seguir las piezas**. |
| El vídeo pesa mucho | Usa el tamaño de tu ventana | Elige un **Tamaño** más pequeño. |
| No puedo guardar el vídeo | Falta FFmpeg | Instálalo y usa **Buscar FFmpeg…**, o guarda **Fotogramas PNG**. |
| Las piezas se atraviesan al animar | No hay conjunto de contacto | Crea un **Conjunto de contacto** (no probado por mí). |
| Reproduzco el estudio pero el diseño no se queda así | Reproducir no cambia el diseño | Pulsa **Conservar posición**. |

---

## 11. Qué está probado y qué no

### Probado por mí en MitCad 0.89.0 (Linux, en español)

- Abrir el modelo, la pestaña **Ensamblaje** y el menú **Ensamblar ▾**.
- El panel **Unión** y su lista de tipos (solo verlo).
- **Accionar unión**: giré el brazo a 60° y cancelé.
- **Animar unión**: se movió sola y la paré con `Esc`.
- **Explosionar**: explosión automática, cambiar el **Factor**, **Reproducir**, **Reproducir hacia atrás**, **Agregar paso** a mano, **Cerrar** y el doble clic en el Navegador.
- **Estudio de movimiento**: cuatro claves en dos uniones y **Reproducir**.
- **Exportar plataforma giratoria…**: tres vídeos MP4 (giro de cámara, explosión y estudio), comprobados después uno a uno (tamaño, número de imágenes y duración).
- Guardar el diseño con `Ctrl` + `S`.

### No probado (lo cuento según la guía oficial)

- **Crear piezas y uniones con el ratón.** Las del modelo las hice con la receta `construir-modelo.json`.
- **Conjunto de contacto**, **Conservar posición**, **Editar/Quitar/Subir/Bajar** paso, **Bucle** y **Velocidad**.
- Exportar en **WebM** o en **Fotogramas PNG**, el estilo realista, y **Girar también la cámara**.
- Poner una vista explosionada en un plano 2D.
- Cambiar el idioma desde Preferencias, y girar la vista con `Mayús` + botón central.
- Las versiones de **Windows** y **Mac**. Los menús deberían ser los mismos, pero no lo he visto.

### Otros avisos

- Las capturas se hicieron en una pantalla virtual, sin tarjeta gráfica. En tu ordenador los colores y los bordes pueden verse algo distintos.
- MitCad saca versiones nuevas muy a menudo. Este manual corresponde a la **0.89.0**; en otra versión los botones pueden cambiar de sitio.
- En esta versión hay nombres que no coinciden del todo entre sí: el cuadro Explosionar dice **Líneas de trayectoria** y el panel del paso dice **Líneas de rastro**. Son lo mismo.

### Fuentes

- Web oficial: <https://mitcad.org/>
- Repositorio: <https://github.com/mitcad/Mitcad>
- Guía de usuario oficial: <https://github.com/mitcad/Mitcad/blob/main/docs/user-guide.md>
- Descargas: <https://github.com/mitcad/Mitcad/releases>
