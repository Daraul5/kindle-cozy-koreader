#!/usr/bin/env bash
# hacer-stickers.sh — convierte imágenes o iconos en figuritas para los
# estantes de Bookshelf (KOReader): escala de grises, interior relleno y
# borde blanco tipo sticker, para que se vean igual en modo claro y oscuro.
#
# Uso:
#   ./hacer-stickers.sh [opciones] [carpeta_entrada] [carpeta_salida]
#
#   carpeta_entrada  imágenes .png/.jpg/.svg   (por defecto: ./entrada)
#   carpeta_salida   donde quedan los .png     (por defecto: ./salida-stickers)
#
# Opciones:
#   -b   cerrar la base: para figuras cortadas abajo (bustos), así el
#        relleno blanco no se escapa por la parte inferior
#   -h   ayuda
#
# Necesita ImageMagick 7 (comando `magick`) y, para .svg, rsvg-convert
# (paquete librsvg). Funciona en Linux, macOS y Windows con WSL.

set -euo pipefail

SELLAR=0
while getopts "bh" opt; do
    case $opt in
        b) SELLAR=1 ;;
        h) sed -n '2,19p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) exit 1 ;;
    esac
done
shift $((OPTIND - 1))

DIR="$(cd "$(dirname "$0")" && pwd)"
IN="${1:-$DIR/entrada}"
OUT="${2:-$DIR/salida-stickers}"

command -v magick >/dev/null || { echo "Falta ImageMagick 7 (comando 'magick')."; exit 1; }
mkdir -p "$OUT"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

shopt -s nullglob nocaseglob
archivos=("$IN"/*.png "$IN"/*.jpg "$IN"/*.jpeg "$IN"/*.svg)
[ ${#archivos[@]} -gt 0 ] || { echo "No hay imágenes en $IN"; exit 1; }

for f in "${archivos[@]}"; do
    nombre="$(basename "${f%.*}")"
    # 1. A PNG transparente, grande y recortado al dibujo
    if [[ "${f,,}" == *.svg ]]; then
        command -v rsvg-convert >/dev/null || { echo "Falta rsvg-convert para $f"; continue; }
        rsvg-convert -h 500 -b none "$f" -o "$TMP/a.png"
    else
        magick "$f" -resize 500x500 "$TMP/a.png"
    fi
    magick "$TMP/a.png" -trim +repage "$TMP/a.png"
    w=$(magick identify -format %w "$TMP/a.png"); h=$(magick identify -format %h "$TMP/a.png")

    # 2. Silueta: lo que no se alcanza desde fuera es interior, y se rellena
    sello=()
    if [ $SELLAR -eq 1 ]; then
        g=$(magick "$TMP/a.png" -alpha extract -threshold 10% -crop "x6+0+$((h - 6))" +repage -format '%@' info:)
        bw=${g%%x*}; resto=${g#*+}; x0=${resto%%+*}
        sello=(-fill white -draw "rectangle $x0,$((h - 4)) $((x0 + bw)),$h")
    fi
    magick "$TMP/a.png" -alpha extract -threshold 10% -morphology Close Disk:5 "${sello[@]}" \
        -bordercolor black -border 16 \
        -fill gray50 -draw 'color 0,0 floodfill' \
        -fill white -opaque black -fill black -opaque gray50 \
        -morphology Dilate Disk:9 "$TMP/mask.png"

    # 3. Base blanca con la silueta + dibujo encima, en grises
    magick "$TMP/a.png" -bordercolor none -border 16 "$TMP/b.png"
    magick "$TMP/mask.png" \( +clone \) -compose CopyOpacity -composite -fill white -colorize 100 "$TMP/base.png"
    magick "$TMP/base.png" "$TMP/b.png" -compose over -composite \
        -colorspace Gray -define png:color-type=4 "$OUT/$nombre.png"
    echo "✓ $nombre.png"
done

echo
echo "Listo. Copia los PNG de $OUT a la carpeta del Kindle:"
echo "  koreader/settings/bookshelf/ornaments/"
