#!/usr/bin/env bash
# hacer-pared.sh — convierte portadas (discos, libros, pósters…) en cuadros
# enmarcados y colgados de un clavo, en blanco y negro, para la vista de
# módulos de Bookshelf (KOReader).
#
# Uso:
#   ./hacer-pared.sh [carpeta_portadas] [carpeta_salida]
#
#   carpeta_portadas  imágenes .jpg/.png       (por defecto: ./entrada)
#   carpeta_salida    donde quedan los cuadros (por defecto: ./salida-pared)
#
# Después:
#   1. Copia la carpeta de salida al Kindle como
#      koreader/settings/bookshelf/ornaments/mi-pared/
#   2. En Bookshelf abre la vista de módulos (botón de cuadrícula, abajo a la
#      derecha), pulsa el lápiz, añade módulos "Ornament" y elige tus cuadros.
#      Ponle "Zoom" como acción al tocar para verlos en grande.
#
# Necesita ImageMagick 7 (comando `magick`).

set -euo pipefail
[ "${1:-}" = "-h" ] && { sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 0; }

DIR="$(cd "$(dirname "$0")" && pwd)"
IN="${1:-$DIR/entrada}"
OUT="${2:-$DIR/salida-pared}"

command -v magick >/dev/null || { echo "Falta ImageMagick 7 (comando 'magick')."; exit 1; }
mkdir -p "$OUT"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

shopt -s nullglob nocaseglob
archivos=("$IN"/*.jpg "$IN"/*.jpeg "$IN"/*.png "$IN"/*.webp)
[ ${#archivos[@]} -gt 0 ] || { echo "No hay portadas en $IN"; exit 1; }

for f in "${archivos[@]}"; do
    nombre="$(basename "${f%.*}")"
    # Portada en grises con un poco de contraste, paspartú blanco y marco
    magick "$f" -colorspace Gray -resize 300x300! -sigmoidal-contrast 3x50% \
        -bordercolor white -border 22 -bordercolor gray40 -border 2 \
        -mattecolor '#3a3a3a' -frame 18x18+6+6 -colorspace Gray "$TMP/marco.png"
    # Sombra
    magick "$TMP/marco.png" \( +clone -background black -shadow 55x7+5+8 \) +swap \
        -background none -layers merge +repage "$TMP/sombra.png"
    W=$(magick identify -format %w "$TMP/sombra.png"); H=$(magick identify -format %h "$TMP/sombra.png")
    arriba=95; cx=$(( (W - 10) / 2 ))
    # Cordón y clavo
    magick -size "${W}x$((H + arriba))" xc:none \
        -stroke '#2a2a2a' -strokewidth 3 -fill none \
        -draw "line 70,$((arriba + 8)) $cx,18" -draw "line $((W - 80)),$((arriba + 8)) $cx,18" \
        \( "$TMP/sombra.png" \) -geometry +0+$arriba -composite \
        -stroke none -fill '#1a1a1a' -draw "circle $cx,16 $((cx + 7)),16" \
        -fill '#9a9a9a' -draw "circle $((cx - 2)),14 $((cx + 1)),14" \
        -colorspace Gray -define png:color-type=4 "$OUT/$nombre.png"
    echo "✓ $nombre.png"
done

echo
echo "Listo. Copia $OUT al Kindle como:"
echo "  koreader/settings/bookshelf/ornaments/mi-pared/"
