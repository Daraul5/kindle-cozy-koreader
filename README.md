# Kindle Cozy para KOReader

Un tema acogedor para **KOReader** que hace que **SimpleUI** y **Bookshelf** funcionen juntos y se vean bonitos sin pasar horas configurando:

- 🏠 **Pantalla de inicio** con reloj, gatito con frase, el libro que estás leyendo y una fila de accesos rápidos
- 📚 **Estantería** con fondo de Hiroshige en la nieve y figuritas en los estantes (gatitos, té, velas, libros, plantas)
- 🌙 **Modo oscuro de verdad**: fondos y estantes cambian con el modo nocturno
- 🖼️ **Fondos de dominio público** de William Morris y Utagawa Hiroshige, preparados para e-ink
- 🛠️ **Herramientas** para crear tus propias figuritas y tu propia **pared de cuadros** con tus discos o libros favoritos

> Pensado para Kindle (probado en Kindle Basic 2024, 1072×1448). En Kobo también funciona, solo cambia la carpeta (ver abajo).

> 📸 Capturas: próximamente.

---

## Requisitos

1. **[KOReader](https://github.com/koreader/koreader)** instalado en tu e-reader
2. El plugin **[SimpleUI](https://github.com/doctorhetfield-cmd/simpleui.koplugin)** (versión 3.1 o superior)
3. El plugin **[Bookshelf](https://github.com/AndyHazz/bookshelf.koplugin)** (versión 6.8 o superior)

Los plugins no vienen incluidos: descárgalos de sus páginas oficiales para tener siempre la última versión.

## Instalación (10 minutos)

### 1. Copia los archivos

1. Descarga este proyecto: botón verde **Code → Download ZIP**, y descomprímelo.
2. Conecta tu e-reader a la computadora **con KOReader cerrado**.
3. Copia la carpeta `koreader` del ZIP **encima** de la que ya tienes en el e-reader (combinar carpetas, no reemplazar):
   - **Kindle:** en la raíz → `koreader/`
   - **Kobo:** dentro de `.adds/` → `.adds/koreader/`

No se borra nada tuyo: solo se añaden fondos, figuritas, fuentes y un preset.

### 2. Pantalla de inicio (SimpleUI)

1. Abre KOReader y entra a los ajustes de SimpleUI.
2. **Home Screen Presets → Import preset → Kindle Cozy**.
3. Aplica el preset **Kindle Cozy** desde **My Presets**.
4. Modo oscuro: en el fondo de pantalla de SimpleUI activa **Invert in Night Mode**.

> **Kobo:** el preset apunta al fondo en la ruta de Kindle. Si no aparece, elígelo a mano en el fondo de SimpleUI: `inicio-camelias-pajaros.png`.

### 3. Estantería (Bookshelf)

1. Abre Bookshelf y entra a **Theme library**.
2. Elige **Kindle Cozy**: trae el fondo de Hiroshige (con su versión oscura) y las figuritas.
3. Para que siga al modo nocturno, deja el aspecto del estante en **Auto** (no en Light).
4. Las figuritas aparecen en la vista de **lomos** (spines). Si quieres más o menos, cambia la frecuencia de adornos en el editor de cada estante.

### 4. Barra de abajo (opcional, 1 minuto)

Para saltar entre las dos pantallas con un toque, en SimpleUI crea una **acción rápida personalizada** de tipo plugin → **Bookshelf** (método `show`) y ponla en la barra inferior. La que usamos:

**Biblioteca · Bookshelf · Inicio · Continuar · Ajustes**

### 5. Fuentes (opcional)

Se incluyen **Inter ExtraBold** y **Caveat** (licencia libre OFL) en `koreader/fonts/`. En el encabezado de Bookshelf puedes usar Inter para el título del libro y Caveat (letra manuscrita) para el autor.

---

## Fondos incluidos

Todos en escala de grises, 1072×1448, con el contraste ajustado para tinta electrónica.

| Para el inicio (claros) | Para la estantería |
|---|---|
| `inicio-camelias-pajaros.png`, Hiroshige | `estante-hiroshige-nieve.png` |
| `inicio-morris-pimpernel.png`, William Morris | `estante-hiroshige-rocas.png` |
| `inicio-virgilia.png`, grabado botánico | `estante-morris-strawberry.png`, William Morris |
| `inicio-flores-moradas.png`, grabado botánico | |

---

## Herramientas

En la carpeta `herramientas/` hay dos scripts. Necesitan **ImageMagick 7** (y `rsvg-convert` para archivos .svg). Funcionan en Linux, macOS y Windows con WSL.

### 🐱 `hacer-stickers.sh`: tus propias figuritas

Convierte cualquier imagen o icono en una figurita para los estantes: escala de grises, interior relleno y borde blanco, para que se vea bien de día y de noche.

```bash
cd herramientas
# pon tus imágenes (.png, .jpg o .svg) en la carpeta entrada/
./hacer-stickers.sh            # resultado en salida-stickers/
./hacer-stickers.sh -b         # para figuras cortadas abajo (bustos)
```

Copia los PNG resultantes a `koreader/settings/bookshelf/ornaments/`.

> **¿Quieres los gatitos mofusand de las capturas?** Ese pack de iconos no es nuestro y no lo redistribuimos. Consíguelo con su autor en **[Ko-fi](https://ko-fi.com/s/cd23ba68e0)**, pon los `.svg` en `entrada/` y pásalos por el script. Mofusand es un personaje de © juno.

### 🖼️ `hacer-pared.sh`: tu pared de cuadros

Convierte portadas de discos, libros o pósters en **cuadros enmarcados colgados de un clavo**, en blanco y negro. Quedan perfectos en la vista de módulos de Bookshelf, como una pared de galería.

```bash
cd herramientas
# pon las portadas en entrada/
./hacer-pared.sh               # resultado en salida-pared/
```

1. Copia `salida-pared/` al e-reader como `koreader/settings/bookshelf/ornaments/mi-pared/`.
2. En Bookshelf abre la **vista de módulos** (botón de cuadrícula ⊞, abajo a la derecha) y pulsa el lápiz.
3. Añade módulos **Ornament** y elige tus cuadros. Como acción al tocar, pon **Zoom** para verlos en grande.

Una forma que queda bien con 7 cuadros es 2-3-2: cada uno de 2×2 celdas, en una página nueva.

> Usa portadas que tengas tú: no subas portadas con derechos de autor a repositorios públicos.

---

## Créditos y licencias

Ver [CREDITOS.md](CREDITOS.md). En resumen: scripts con licencia MIT, figuritas originales con CC BY 4.0, fondos de dominio público y fuentes con licencia OFL.

---

## English (short)

A cozy theme for **KOReader** that makes **SimpleUI** and **Bookshelf** work together: a home screen preset, a Bookshelf theme pack (Hiroshige wallpaper with a dark variant, original shelf ornaments), public-domain e-ink wallpapers (William Morris, Hiroshige), real night-mode support, and two scripts: one to turn any image into a shelf "sticker" and one to turn album or book covers into framed pictures hanging on a wall. Copy the `koreader` folder onto your device, import the SimpleUI preset (*Home Screen Presets → Import preset*) and pick **Kindle Cozy** in Bookshelf's *Theme library*. Requires the [SimpleUI](https://github.com/doctorhetfield-cmd/simpleui.koplugin) and [Bookshelf](https://github.com/AndyHazz/bookshelf.koplugin) plugins.
